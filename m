From: "Namr" <Namr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.numpy
Date: Thu, 17 Jul 2025 01:03:51 +0000
Message-ID: <425456.c3082019395@nixpkgs.nixlore.dev>
In-Reply-To: <425456@nixpkgs.nixlore.dev>
References: <425456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425456#issuecomment-3082019395
X-GitHub-Login: Namr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you disable numpy in versions older than python 3.11, won't that break all packages that rely on numpy in that version (which includes a huge number of the most used python libraries)?
