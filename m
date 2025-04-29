From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_fprint_grosshack: init at 0.3.0
Date: Tue, 29 Apr 2025 20:56:14 +0000
Message-ID: <402506.r2805061569@nixpkgs.nixlore.dev>
In-Reply-To: <402506@nixpkgs.nixlore.dev>
References: <402506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402506#pullrequestreview-2805061569
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be wise to squash the commits, or is the PR fine as-is?

All the changes touching `pkgs/by-name/pa/pam_fprint_grosshack/` should be in one commit titled `pam_fprint_grosshack: init at 0.3.0` and adding yourself to the maintainer list should be in separate commit titled `maintainers: add agvantibo`.
