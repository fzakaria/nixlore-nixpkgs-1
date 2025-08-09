From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdns: init at 1.4.0
Date: Sat, 09 Aug 2025 09:50:49 +0000
Message-ID: <392530.rc2264637111@nixpkgs.nixlore.dev>
In-Reply-To: <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
References: <392530@nixpkgs.nixlore.dev> <392530.patch.2e3da192f26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392530#discussion_r2264637111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdns/package.nix b/pkgs/by-name/sd/sdns/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +        --replace-fail "Test_handler" "Skip_handler"
> +    substituteInPlace server/doh/doh_test.go \
> +        --replace-fail "Test_dohWire" "Skip_dohWire" \
> +        --replace-fail "Test_dohJSON" "Skip_dohJSON"
> +  '';
> +
> +  meta = {
> +    description = "High-performance, recursive DNS resolver server with DNSSEC support, focused on preserving privacy.";

```suggestion
    description = "High-performance, recursive DNS resolver server with DNSSEC support, focused on preserving privacy";
```
Not end with a period (or any punctuation for that matter).
