From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: remove unneeded dependencies from build
Date: Tue, 27 Feb 2024 14:25:46 +0000
Message-ID: <291842.c1966670025@nixpkgs.nixlore.dev>
In-Reply-To: <291842@nixpkgs.nixlore.dev>
References: <291842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291842#issuecomment-1966670025
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They weren't "added by mistake", they were intentional. If they're incorrect, I'd like to know why. The build logs explicitly state that the dependencies were needed.

The [upstream recipe](https://github.com/hyprwm/hyprlock/blob/2c7027d2b5901fb607046e60db650b034e12e261/nix/default.nix) doesn't seem to include them, and I'm able to build the package without them.

I do see log items about `pkg-config` not finding `expat`, but the build succeeds nonetheless.

(FWIW I also run Hyprland, and the built `hyprlock` works for me, too :slightly_smiling_face:)
