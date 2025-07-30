From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Add conffile to gdm-fingerprint
Date: Wed, 30 Jul 2025 15:11:37 +0000
Message-ID: <424733.c3136781769@nixpkgs.nixlore.dev>
In-Reply-To: <424733@nixpkgs.nixlore.dev>
References: <424733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424733#issuecomment-3136781769
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like every use of `pam_env.so` always should like:
> pam_env.so conffile=/etc/pam/environment readenv=0
