From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Sun, 26 Jan 2025 15:31:13 +0000
Message-ID: <373921.rc1929800809@nixpkgs.nixlore.dev>
In-Reply-To: <373921.patch.2a1761b2c336@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.patch.2a1761b2c336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1929800809
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dm-media-converter/default.nix b/pkgs/applications/video/dm-media-converter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dm-media-converter";
> +  version = "2.5.5";
> +
> +  src = fetchurl {
> +    url = "https://drive.usercontent.google.com/download?id=1xBg3mCfvl8TlB4CyacD8YQN0CvHcdn7I&export=download&confirm=t";

Is this really the best source we have for this package?

No Github / Sourceforge / ... project?
