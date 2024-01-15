From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: 1.5.2 -> 1.5.3
Date: Mon, 15 Jan 2024 19:47:33 +0000
Message-ID: <267447.c1892696901@nixpkgs.nixlore.dev>
In-Reply-To: <267447@nixpkgs.nixlore.dev>
References: <267447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267447#issuecomment-1892696901
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`1.5.3` introduced a regression in `nixpkgs` by disabling `pam_lastlog` by default. Proposed the fix as https://github.com/NixOS/nixpkgs/pull/281182
