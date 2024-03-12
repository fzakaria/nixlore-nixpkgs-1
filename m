From: "j-brn" <j-brn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] looking-glass-client: B6 -> B7-rc1
Date: Tue, 12 Mar 2024 12:06:38 +0000
Message-ID: <295287.rc1521347518@nixpkgs.nixlore.dev>
In-Reply-To: <295287.patch.7e409bb2f28b@nixpkgs.nixlore.dev>
References: <295287@nixpkgs.nixlore.dev> <295287.patch.7e409bb2f28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295287#discussion_r1521347518
X-GitHub-Login: j-brn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -30,6 +31,7 @@
>  , pulseaudio
>  , libsamplerate
>  
> +, openGLSupport ? false

I'm not 100% sure if it is a good idea to disable it by default.
