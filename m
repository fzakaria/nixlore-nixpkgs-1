From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.hyprland: brightness doesn't work by default
Date: Sun, 02 Feb 2025 07:41:07 +0000
Message-ID: <378681.c2629283177@nixpkgs.nixlore.dev>
In-Reply-To: <378681@nixpkgs.nixlore.dev>
References: <378681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378681#issuecomment-2629283177
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing extra programs is left to the user, as we don't want to force people to have programs that they don't need. `brightnessctl` is simply what vaxry uses and what he put in the generated config file. That's why Hyprland explicitly notifies that it is using a generated config, and it should be modified as needed.
