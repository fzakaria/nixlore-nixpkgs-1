From: "heyzec" <heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.hyprland.envVars.enable` breaks SDDM and X11 sessions
Date: Thu, 02 May 2024 11:24:08 +0000
Message-ID: <308287.c2090258084@nixpkgs.nixlore.dev>
In-Reply-To: <308287@nixpkgs.nixlore.dev>
References: <308287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308287#issuecomment-2090258084
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, enabling that option fixed the issue! Would be nice if there is an config assertion for this.
