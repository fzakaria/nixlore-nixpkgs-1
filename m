From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Tue, 17 Dec 2024 20:53:26 +0000
Message-ID: <362462.rc1889205571@nixpkgs.nixlore.dev>
In-Reply-To: <362462.patch.12a146bfde5b@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.patch.12a146bfde5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1889205571
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -1,67 +1,34 @@
> [...]
>    meta = {
>      description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";
>      homepage = "https://www.frida.re";
>      license = lib.licenses.wxWindows;
>      maintainers = with lib.maintainers; [ s1341 ];
> -    platforms = [ "aarch64-darwin" "x86_64-linux" ];
> +    platforms = [
> +      "aarch64-darwin"

if it doesn't work on darwin, this should be removed.
