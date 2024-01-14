From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add systemd dependencies for depends
Date: Sun, 14 Jan 2024 11:49:57 +0000
Message-ID: <273642.c1890929262@nixpkgs.nixlore.dev>
In-Reply-To: <273642@nixpkgs.nixlore.dev>
References: <273642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273642#issuecomment-1890929262
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of; I'm not sure the sysroot logic really makes sense, because the mount unit generated in the final system isn't correct in that case. See also https://github.com/NixOS/nixpkgs/pull/270611 for more discussion of the problem (and a potential solution).
