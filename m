From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoraxy: init at 3.0.5
Date: Mon, 20 May 2024 20:16:09 +0000
Message-ID: <312849.rc1607232216@nixpkgs.nixlore.dev>
In-Reply-To: <312849.patch.6489c9968b44@nixpkgs.nixlore.dev>
References: <312849@nixpkgs.nixlore.dev> <312849.patch.6489c9968b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312849#discussion_r1607232216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoraxy/package.nix b/pkgs/by-name/zo/zoraxy/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-YI6LSccPDnVhGyPIEFIF41ex0WJlHtb3nP+8+1G/LA0=";
> +
> +  # For some reason the acme_test.go references a stackoverflow.pem file not present in the repository
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A general purpose HTTP reverse proxy and forwarding tool written in Go.";

```suggestion
    description = "A general purpose HTTP reverse proxy and forwarding tool written in Go";
```
