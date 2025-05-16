From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csend: init at 0.1.1
Date: Fri, 16 May 2025 22:18:34 +0000
Message-ID: <407578.rc2093733793@nixpkgs.nixlore.dev>
In-Reply-To: <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
References: <407578@nixpkgs.nixlore.dev> <407578.patch.071d9f93d150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407578#discussion_r2093733793
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csend/package.nix b/pkgs/by-name/cs/csend/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv build/posix/csend_posix $out/bin
> +  '';
> +
> +  meta = {
> +    description = "A peer-to-peer (P2P) chat application designed to run on both modern POSIX-compliant systems";

```suggestion
    description = "Peer-to-peer (P2P) chat application designed to run on both modern POSIX-compliant systems";
```
