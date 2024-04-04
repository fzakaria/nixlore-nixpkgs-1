From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell /tmp/ directories deleted while still in use
Date: Thu, 04 Apr 2024 20:13:11 +0000
Message-ID: <299272.c2038126198@nixpkgs.nixlore.dev>
In-Reply-To: <299272@nixpkgs.nixlore.dev>
References: <299272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299272#issuecomment-2038126198
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to [this reddit comment](https://www.reddit.com/r/NixOS/comments/ozb9ov/comment/h7zttzo/), nixos uses systemd's defaults, which is to delete tempfiles after 10 days.
