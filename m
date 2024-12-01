From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner configure blows up on config file on nixos-unstable
Date: Sun, 01 Dec 2024 20:24:32 +0000
Message-ID: <356717.c2510237282@nixpkgs.nixlore.dev>
In-Reply-To: <356717@nixpkgs.nixlore.dev>
References: <356717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356717#issuecomment-2510237282
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that `remarshal`'s `--stringify` flag will help here. I have opened #360860 with this change.
