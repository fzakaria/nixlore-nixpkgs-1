From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add autologin support
Date: Sat, 26 Jul 2025 17:05:45 +0000
Message-ID: <395741.c3122161636@nixpkgs.nixlore.dev>
In-Reply-To: <395741@nixpkgs.nixlore.dev>
References: <395741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395741#issuecomment-3122161636
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor, I agree. Adding a command option would be a really nice feature. Then Hyprland (or another compositor or DE)  could be launched with something like:
 `autoLogin.command = "${pkgs.hyprland}/bin/Hyprland > /dev/null";`
