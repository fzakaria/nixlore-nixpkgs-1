From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pypdfium2
Date: Fri, 31 Jan 2025 01:09:35 +0000
Message-ID: <378154.c2626066068@nixpkgs.nixlore.dev>
In-Reply-To: <378154@nixpkgs.nixlore.dev>
References: <378154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378154#issuecomment-2626066068
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause: the headers aren't being downloaded from a fixed commit. See https://github.com/NixOS/nixpkgs/pull/378156#issuecomment-2626058511
