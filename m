From: "PacificViking" <PacificViking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyprprop: init at 1.0-20230314
Date: Mon, 01 Jan 2024 22:52:20 +0000
Message-ID: <278114.rc1439095078@nixpkgs.nixlore.dev>
In-Reply-To: <278114.rc1439075165@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev> <278114.rc1439075165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114#discussion_r1439095078
X-GitHub-Login: PacificViking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprevents/default.nix b/pkgs/tools/wayland/hyprevents/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/vilari-mickopf/hyprevents";
> +    rev = "95426ae4dac70c6e6ed67918dbf3bdedfdf28f37";
> +    sha256 = "sha256-SLt2ukCJbfkvnGLgy9x7/3BoI2OqC4VIdgM5z768EXc=";
> +  };
> +
> +  patches = [ ./0001-move-event_loader-event_handler-make-it-executable.patch ];

Sorry... this comment was hidden for some reason. I should probably try but the projects' maintainer doesn't seem active?
