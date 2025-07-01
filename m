From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery: 2.53.3 -> 3.4.0
Date: Tue, 01 Jul 2025 12:45:05 +0000
Message-ID: <417877.rc2177515508@nixpkgs.nixlore.dev>
In-Reply-To: <417877.rc2177504564@nixpkgs.nixlore.dev>
References: <417877@nixpkgs.nixlore.dev> <417877.rc2177504564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417877#discussion_r2177515508
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -64,6 +64,8 @@
>  
>  - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
>  
> +- `go-mockery` has been updated to v3. For migration instructions see the [upstream documentation](https://vektra.github.io/mockery/latest/v3/). If v2 is still required `go-mockery_v2` has been added but will be removed on or before 2029-12-31 in-line with it's [upstream support lifecycle](https://vektra.github.io/mockery/latest/v3/#v2-support-lifecycle).

Yeah I'm very surprised it's that long.
I know there's always projects/companies that are slow to catch up but I doubt the breaking changes from v2 to v3 are that mega that you'd need 4 years to bite the bullet and migrate :sweat_smile:
