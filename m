From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Thu, 29 May 2025 20:29:51 +0000
Message-ID: <404233.rc2114701579@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.73e8a483e6ba@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.73e8a483e6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2114701579
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -2958,6 +2958,41 @@ runTests {
>      expected = "-X PUT --data '{\"id\":0}' --retry 3 --url https://example.com/foo --url https://example.com/bar --verbose";
>    };
>  
> +  testToCommandLine = {
> +    expr = cli.toCommandLine cli.gnuOptionFormat {

suggestion: If you remove the Go option format (IMO not needed) we dont need tests as well =)
