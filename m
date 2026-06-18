From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-vdagent: init
Date: Thu, 18 Jun 2026 16:13:10 +0000
Message-ID: <266080.c4743929531@nixpkgs.nixlore.dev>
In-Reply-To: <266080@nixpkgs.nixlore.dev>
References: <266080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266080#issuecomment-4743929531
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if NixOS services can be used to run user space clients? Shouldn't this belong to home-manager?

`systemd.user.services.*` already exist. Why not use it instead of introducing a dependency on home-manager?
