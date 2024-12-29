From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 29 Dec 2024 23:35:39 +0000
Message-ID: <369259.c2564867259@nixpkgs.nixlore.dev>
In-Reply-To: <369259@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#issuecomment-2564867259
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, the build fails because of #366359, I've been working on this with `doCheck = false` in hatch's package definition.
