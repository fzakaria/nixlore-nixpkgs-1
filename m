From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Thu, 10 Jul 2025 20:15:41 +0000
Message-ID: <415884.c3058914543@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3058914543
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~Is the patch we have currently able to be upstreamed/fixed in Bazaar proper or is it a Nix specific thing that wouldn't make sense to do so?~
> 
> never mind the patch is for libglycin

Yeah this patch is used to make libglycin find `bwrap` because otherwise it'll clear the PATH which I've just overridden. It's specific to non-FHS linuces.
