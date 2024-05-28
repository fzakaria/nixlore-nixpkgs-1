From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 19:42:04 +0000
Message-ID: <315411.rc1617809550@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1617804097@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1617804097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617809550
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -196,6 +196,25 @@ runTests {
>      expected = "hellohellohellohellohello";
>    };
>  
> +  testTrimString = {
> +    expr = mapAttrs strings.trim {

> By the way, you can run the tests in a local clone with `nix-build lib/tests/release.nix`.

Thanks!
