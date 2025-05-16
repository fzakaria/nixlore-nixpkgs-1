From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-lasuite: init at 0.0.9
Date: Fri, 16 May 2025 13:26:11 +0000
Message-ID: <401770.c2886724529@nixpkgs.nixlore.dev>
In-Reply-To: <401770@nixpkgs.nixlore.dev>
References: <401770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401770#issuecomment-2886724529
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please update to 0.0.8 so we get Python 3.13 support.

I bumped to 0.0.8 but we need `django_5` to pass tests.
Since https://github.com/NixOS/nixpkgs/pull/396590 is in progress, I put this PR as draft. I think we should wait the full django5 support
