From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Mon, 26 Feb 2024 11:27:29 +0000
Message-ID: <264621.c1963918865@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1963918865
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything, libvpl should be patched to also look in `/run/opengl-driver/lib/`.

Why `/run/opengl-driver/lib/`?

EDIT: nvm, it took a reboot to update the tmpfiles.
