From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprland: 0.40.0-unstable-2024-05-05 -> 0.41.1; hyprwayland-scanner: 0.3.4 -> 0.3.10; hyprlandPlugins.hy3: 0.40.0 -> 0.41.0; hyprutils: init at 0.1.2
Date: Wed, 12 Jun 2024 12:20:58 +0000
Message-ID: <319131.c2162870940@nixpkgs.nixlore.dev>
In-Reply-To: <319131@nixpkgs.nixlore.dev>
References: <319131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319131#issuecomment-2162870940
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fufexan can hyprland-protocols be safely removed since v40.0 does not use it anymore?

@JohnRTitor you mean the package or the build input? I don't think we should remove the package as there's still a possibility that we'll drop the git submodule upstream in the future.



> @fufexan given that 0.40.0 has some issues with external monitors, can this be backported to the stable channel?

Definitely.
