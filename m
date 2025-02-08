From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: fix broken symlink from doc to out
Date: Sat, 08 Feb 2025 21:40:54 +0000
Message-ID: <380425.c2645954048@nixpkgs.nixlore.dev>
In-Reply-To: <380425@nixpkgs.nixlore.dev>
References: <380425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380425#issuecomment-2645954048
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think fixing the symlink makes the default output depend on the doc output, which defeats the purpose of having a separate output.
