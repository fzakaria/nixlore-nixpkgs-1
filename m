From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.18.1 -> 4.20.0
Date: Sat, 09 Nov 2024 07:20:22 +0000
Message-ID: <354695.c2466093941@nixpkgs.nixlore.dev>
In-Reply-To: <354695@nixpkgs.nixlore.dev>
References: <354695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354695#issuecomment-2466093941
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will re‐break the build on Darwin, sadly, even as it incorporates upstream patches for the platform. IIRC @reckenrode said that the new Meson build system needed fixes when he looked at doing the update, though it is hard to tell as there are other blockers here preventing testing that (unconditional `bubblewrap` and `systemd` inputs, e.g.).
