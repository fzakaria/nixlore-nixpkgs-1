From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Add conffile to gdm-fingerprint
Date: Sat, 09 Aug 2025 19:02:39 +0000
Message-ID: <424733.r3103216287@nixpkgs.nixlore.dev>
In-Reply-To: <424733@nixpkgs.nixlore.dev>
References: <424733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424733#pullrequestreview-3103216287
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree this pattern matches the other references to `pam_env.so` in this file.

If this fixes the issue for you, seems worth trying.
