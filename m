From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Sun, 17 Nov 2024 19:36:48 +0000
Message-ID: <355416.c2481478063@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2481478063
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoding that would be ugly. Treating the `Exec` line inside the desktop file (if it has `uwsm start`) verbatim would be a way to go. Though this could be abused to produce an infinite loop.
