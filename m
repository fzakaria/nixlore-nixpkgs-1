From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: dont set "plasma" to `services.xserver.displayManager.defaultSession`
Date: Tue, 27 Feb 2024 03:26:52 +0000
Message-ID: <291507.r1902447646@nixpkgs.nixlore.dev>
In-Reply-To: <291507@nixpkgs.nixlore.dev>
References: <291507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291507#pullrequestreview-1902447646
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this is a good idea as there's now nothing to deprioritize plasma (wayland) on plasma 5 when plasma's the only DE enabled.
