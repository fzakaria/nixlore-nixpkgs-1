From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.12
Date: Sat, 17 May 2025 03:24:59 +0000
Message-ID: <407805.c2888017737@nixpkgs.nixlore.dev>
In-Reply-To: <407805@nixpkgs.nixlore.dev>
References: <407805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407805#issuecomment-2888017737
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the argument `-nl` (no log), chipsec tries to create logs in its own nix store path and exits with an exception before doing any work. Should this path be patched to /var/log/chipsec or -nl added to the wrapper?
