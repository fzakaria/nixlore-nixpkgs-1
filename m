From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: 0.0.20230223 -> 0-unstable-2023-12-11; unbreak
Date: Wed, 09 Apr 2025 07:35:39 +0000
Message-ID: <396987.rc2034687371@nixpkgs.nixlore.dev>
In-Reply-To: <396987.patch.1c1e0be5547c@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev> <396987.patch.1c1e0be5547c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987#discussion_r2034687371
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
> +
> +    subPackages = [ "." ];
> +
> +    ldflags = [
> +      "-s"
> +      "-w"

```suggestion
```

implied by -s
