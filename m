From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add webrtc support on wayland
Date: Sun, 23 Jun 2024 10:55:06 +0000
Message-ID: <321710.c2184942447@nixpkgs.nixlore.dev>
In-Reply-To: <321710@nixpkgs.nixlore.dev>
References: <321710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321710#issuecomment-2184942447
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems like [here](https://github.com/Vencord/Vesktop/blob/0e49e5e8f6bf3727a7d4bc0a4dfe12cf05fcfd5a/scripts/start.ts#L11) vesktop uses the environment variable `ELECTRON_LAUNCH_FLAGS` to start modules. This variable is not defined on my system nor in this package. So it really does look to me like the issue is caused by a missing flag in the package.
