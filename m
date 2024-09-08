From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sun, 08 Sep 2024 20:31:31 +0000
Message-ID: <334557.c2336815741@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2336815741
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for this program, `Type=oneshot` seems the correct one - since the behaviour 

> By setting Type=simple, running systemctl start renovate.service will now exit immediately, instead of waiting for the service to finish.

you can always use `systemctl start --no-block renovate.service` if you don't care when the program finishes.

> It is wrong semantically if your service runs for a long time, but is shown as activating in systemd.

citation needed :)
it's just fine
