From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aegisub: 3.3.3 -> feature_11
Date: Fri, 05 Apr 2024 03:45:59 +0000
Message-ID: <301606.rc1552790683@nixpkgs.nixlore.dev>
In-Reply-To: <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev> <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606#discussion_r1552790683
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -2,162 +2,214 @@
> [...]
> -  ++ optional pulseaudioSupport libpulseaudio
> -  ++ optional spellcheckSupport hunspell
> -  ;
> -
> -  enableParallelBuilding = true;
> +  buildInputs =
> +    [
> +      fontconfig

Please place the reformatting in a separate commit before the changes. Or even in a separate PR if you wish.

(Nor does it follow [RFC 166](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md): do you use formatters other than `nixfmt-rfc-style`?)
