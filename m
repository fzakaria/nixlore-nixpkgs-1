From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Sun, 09 Mar 2025 00:53:07 +0000
Message-ID: <375774.c2708593822@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#issuecomment-2708593822
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the implication of `WITH_PROTOBUF` being set? 

I was under the impression this causes opencv to use a vendorded library and we didn't want to do that (it was delibrately removed from opencv awhile ago).

I was also under the impression that we don't need protobuf as a dependency if we enable `WITH_PROTOBUF`, sorry I don't have time to trial it myself though, we are having a big weather event here!

Do we know when we want to use vendored libraries or not on nix? I am unaware of the sort of policy on that.
