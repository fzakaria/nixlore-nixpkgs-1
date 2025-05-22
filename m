From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: Don't remove shell scripts, they are invoked by JetBrains Gateway
Date: Thu, 22 May 2025 11:41:52 +0000
Message-ID: <409655.c2900909043@nixpkgs.nixlore.dev>
In-Reply-To: <409655@nixpkgs.nixlore.dev>
References: <409655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409655#issuecomment-2900909043
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the original launcher still work? I am sure we had a reason not to use the original launcher. Did you test with the other IDEs too, or just Rider? 

I tested that i can open and use Rider and WebStorm specifically using the normal launchers still. 

I don't really understand why those shell scripts were being deleted in the first place.

Though I have not tested if I can run them via the script directly. That is not what is referenced on the bin folder.
