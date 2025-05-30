From: "dseum" <dseum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: hash mismatch in fixed-output derivation for spotify-1.2.64.408 aarch64
Date: Fri, 30 May 2025 09:17:47 +0000
Message-ID: <411745.c2921749880@nixpkgs.nixlore.dev>
In-Reply-To: <411745@nixpkgs.nixlore.dev>
References: <411745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411745#issuecomment-2921749880
X-GitHub-Login: dseum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've confirmed that both aarch64 and x86_64 archives now have 1.2.64.408.g0a9b557c. I'm going to attribute the issue to temporary inconsistency with the archive snapshots and close it.
