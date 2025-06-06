From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 16:24:53 +0000
Message-ID: <414375.rc2132494402@nixpkgs.nixlore.dev>
In-Reply-To: <414375.patch.e9c5db1622fb@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.patch.e9c5db1622fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132494402
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/uds/package.nix b/pkgs/by-name/ud/uds/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  git,
> +}:
> +buildGoModule rec {
> +  pname = "uds";
> +  version = "0.27.6";
> +
> +  meta = {
> +    description = "A secure runtime platform for National Security. https://uds.defenseunicorns.com/";

Descriptions should not start with an article nor have any punctuation. They should also be simple phrases that complete the sentence "[package] is a/an..."
```suggestion
    description = "Secure runtime platform for national security";
```
