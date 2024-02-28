From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc-bin: init at 3.0.20
Date: Wed, 28 Feb 2024 23:01:04 +0000
Message-ID: <291405.rc1506777461@nixpkgs.nixlore.dev>
In-Reply-To: <291405@nixpkgs.nixlore.dev>
References: <291405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291405#discussion_r1506777461
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bin-macos/package.nix b/pkgs/by-name/vl/vlc-bin-macos/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "3.0.20";
> +
> +  src = fetchurl {
> +    url = "http://get.videolan.org/vlc/${finalAttrs.version}/macosx/vlc-${finalAttrs.version}-${variant}.dmg";
> +    hash = {
> +      "arm64" = "sha256-XV8O5S2BmCpiL0AhkopktHBalVRJniDDPQusIlkLEY4=";
> +      "intel64" = "sha256-pNwUQfyrjiuQxil0zlOZu4isv2xw1U8hxhWNn7H7onk=";
> +      "universal" = "sha256-IqGPOWzMmHbGDV+0QxFslv19BC2J1Z5Qzcuja/Od1Us=";

Is it really necessary to provide a universal one, if there are native variants for both platforms?
