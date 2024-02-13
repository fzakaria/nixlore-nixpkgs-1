From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 11:45:51 +0000
Message-ID: <288509.c1941309663@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941309663
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran a quick benchmark on one of my desktop configs. The patch doesn't make a lot of difference, but disabling `environment.stub-ld.enable` saves a whopping 80MiB of evaluation. A 4% difference on my fairly complete desktop config.

![Screenshot from 2024-02-13 12-38-13](https://github.com/NixOS/nixpkgs/assets/3248/c23f0b70-06ed-4355-9ae4-fcf805fb59cc)
