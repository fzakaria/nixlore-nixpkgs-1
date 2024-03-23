From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Sat, 23 Mar 2024 22:00:11 +0000
Message-ID: <294716.rc1536698512@nixpkgs.nixlore.dev>
In-Reply-To: <294716.rc1530295729@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev> <294716.rc1530295729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#discussion_r1536698512
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mediasynclite";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "iBroadcastMediaServices";
> +    repo = "MediaSyncLiteLinux";
> +    rev = "d0d5caa2a1bb260f8081e4cf49cb0219b123f682";

No, git hash is used only if no proper git tag in upstream repo.
