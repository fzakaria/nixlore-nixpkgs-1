From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] mattermostLatest: init at 10.4.1; mattermost: 9.11.6 -> 9.11.7
Date: Sun, 19 Jan 2025 20:50:22 +0000
Message-ID: <375146.c2601016921@nixpkgs.nixlore.dev>
In-Reply-To: <375146@nixpkgs.nixlore.dev>
References: <375146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375146#issuecomment-2601016921
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only commit that's out of line is due to https://github.com/NixOS/nixpkgs/blame/08e9df6c6126655718a197f5f1274d00206d92cb/pkgs/by-name/ma/mattermost/package.nix#L147 which fixed string escaping.
