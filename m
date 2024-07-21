From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Sun, 21 Jul 2024 19:31:39 +0000
Message-ID: <279011.rc1685799582@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.0e639f2cc077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1685799582
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix b/pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postInstall = ''
> +    rmdir $out/bin
> +    ln -s $out/libexec/gancio-plugin-telegram/deps/gancio-plugin-telegram/index.js $out/
> +    ln -s $out/libexec/gancio-plugin-telegram/node_modules $out/
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
