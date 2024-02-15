From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwalkingpad: init at 0.1-git.556bca7
Date: Thu, 15 Feb 2024 11:49:54 +0000
Message-ID: <289023.rc1490893400@nixpkgs.nixlore.dev>
In-Reply-To: <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
References: <289023@nixpkgs.nixlore.dev> <289023.patch.061831c67a31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289023#discussion_r1490893400
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qwalkingpad/default.nix b/pkgs/applications/misc/qwalkingpad/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop Application for the Kingsmith WalkingPad";
> +    homepage = "https://github.com/DorianRudolph/QWalkingPad";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ avaq ];
> +    platforms = platforms.unix;

I'm not sure if the value for platforms is quite right, as I've only tested on `x86_64-linux`
