From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: `xwayland` is still a dependency with `programs.hyprland.xwayland.enable = false;`
Date: Wed, 27 Mar 2024 16:03:33 +0000
Message-ID: <299433.c2023146733@nixpkgs.nixlore.dev>
In-Reply-To: <299433@nixpkgs.nixlore.dev>
References: <299433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299433#issuecomment-2023146733
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. You might need to override its hyprland dep as well to get rid of xwayland completely.
