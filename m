From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legba: init at 0.6.0
Date: Sun, 19 Nov 2023 21:46:30 +0000
Message-ID: <267833.rc1398500511@nixpkgs.nixlore.dev>
In-Reply-To: <267833.patch.963372bb1162@nixpkgs.nixlore.dev>
References: <267833@nixpkgs.nixlore.dev> <267833.patch.963372bb1162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267833#discussion_r1398500511
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legba/package.nix b/pkgs/by-name/le/legba/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ openssl.dev ];
> +
> +  # Paho C test fails due to permission issue
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A multiprotocol credentials bruteforcer / password sprayer and enumerator";
> +    homepage = "https://github.com/evilsocket/legba";

Allow tools (e.g., `nix-update`) to add the link to the changelog to commit message.

```suggestion
    homepage = "https://github.com/evilsocket/legba";
    changelog = "https://github.com/evilsocket/legba/releases/tag/v${version}";
```
