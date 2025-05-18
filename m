From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Sun, 18 May 2025 20:22:48 +0000
Message-ID: <401770.c2889192538@nixpkgs.nixlore.dev>
In-Reply-To: <401770@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#issuecomment-2889192538
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built using:
`nix-build -E '((import ./. { }).pkgs.python313.override { packageOverrides = (self: super: { django = self.django_5_2; }); }).pkgs.django-lasuite'`

~Seems that a test of django 5.2 does not pass in python 3.12~ I was mistaken, I retried to build it with python 3.12 and it worked.
