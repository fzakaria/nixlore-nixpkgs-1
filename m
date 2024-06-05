From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Wed, 05 Jun 2024 09:48:18 +0000
Message-ID: <286587.c2149366188@nixpkgs.nixlore.dev>
In-Reply-To: <286587@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#issuecomment-2149366188
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. I'm planning to rework this PR anyway, e.g. adding options for `pam_systemd_loadkey` to `security.pam.services.*`
