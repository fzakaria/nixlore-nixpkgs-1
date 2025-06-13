From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 8.4 -> 8.5
Date: Fri, 13 Jun 2025 17:06:22 +0000
Message-ID: <416220.c2970986788@nixpkgs.nixlore.dev>
In-Reply-To: <416220@nixpkgs.nixlore.dev>
References: <416220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416220#issuecomment-2970986788
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the keybind changes considered breaking? IMO that's minor enough to not prevent a backport.

The fact that they recommend a manual upgrade step (reverse your filepos history) is an indication for a no, but then again, I'm not sure if doing backports for nano is actually worth it.
