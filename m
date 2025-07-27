From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add autologin support
Date: Sun, 27 Jul 2025 00:17:19 +0000
Message-ID: <395741.c3123609425@nixpkgs.nixlore.dev>
In-Reply-To: <395741@nixpkgs.nixlore.dev>
References: <395741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395741#issuecomment-3123609425
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what the correct answer is given that I no longer use Hyprland but here's a _starting point_ for you:
> 
> ```nix
> services.greetd.settings.initial_session.command = lib.mkForce "${lib.getExe config.programs.hyprland.package}";
> ```

@thefossguy good news! The line you suggested that I add worked. Thank you for the help.
