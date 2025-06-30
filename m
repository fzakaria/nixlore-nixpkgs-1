From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS auto scrub service fails if a pool is already being scrubbed
Date: Mon, 30 Jun 2025 22:58:47 +0000
Message-ID: <361952.c3021093804@nixpkgs.nixlore.dev>
In-Reply-To: <361952@nixpkgs.nixlore.dev>
References: <361952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361952#issuecomment-3021093804
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn One example would be if a user manually started a scrub for some reason. Then the systemd timer tries to run as normally scheduled and would fail due to the running scrub. Also I thought scrubs are run monthly by default (not 100% sure).
