From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cargo vendor filterer
Date: Mon, 15 Sep 2025 05:23:45 +0000
Message-ID: <405120.rc2347903367@nixpkgs.nixlore.dev>
In-Reply-To: <405120.patch.4818ed6e878f@nixpkgs.nixlore.dev>
References: <405120@nixpkgs.nixlore.dev> <405120.patch.4818ed6e878f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405120#discussion_r2347903367
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-vendor-filterer/package.nix b/pkgs/by-name/ca/cargo-vendor-filterer/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  meta = with lib; {
> +    description = "Cargo subcommand like cargo vendor, but with filtering";
> +    mainProgram = "cargo-vendor-filterer";
> +    homepage = "https://github.com/coreos/cargo-vendor-filterer";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [
> +      gauravjuvekar
> +    ];

```suggestion
  meta = {
    description = "Cargo subcommand like cargo vendor, but with filtering";
    mainProgram = "cargo-vendor-filterer";
    homepage = "https://github.com/coreos/cargo-vendor-filterer";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      gauravjuvekar
    ];
```
