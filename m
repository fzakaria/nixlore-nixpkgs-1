From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 16:05:51 +0000
Message-ID: <392804.rc2109616615@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2109616615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml

Also, after this is merged, we need to update https://github.com/NixOS/calamares-nixos-extensions/blob/63620df329c29fafc4928414fcde5d73f5b24f31/modules/nixos/main.py#L122-L123
