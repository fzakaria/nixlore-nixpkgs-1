From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.trivial-builders.references: provide passthru attributes and override interface on non-Linux platforms
Date: Tue, 19 Mar 2024 08:54:40 +0000
Message-ID: <273183.rc1529963744@nixpkgs.nixlore.dev>
In-Reply-To: <273183.patch.507db5e1958b@nixpkgs.nixlore.dev>
References: <273183@nixpkgs.nixlore.dev> <273183.patch.507db5e1958b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273183#discussion_r1529963744
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix

I'd rather suggest to keep static attribute names, but set `meta.platforms` so that the attributes aren't evaluated outside linux
