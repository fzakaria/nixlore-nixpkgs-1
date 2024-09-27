From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add `su` to path
Date: Fri, 27 Sep 2024 21:12:13 +0000
Message-ID: <344947.c2380065739@nixpkgs.nixlore.dev>
In-Reply-To: <344947@nixpkgs.nixlore.dev>
References: <344947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344947#issuecomment-2380065739
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I don't like about this is that tailscaled will have access to all wrappers. But then again, it runs as root anyway and `su` is not used to gain privileges but lose them, so I believe that is fine.
