From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-man-pages: Parallelise compression
Date: Tue, 11 Feb 2025 09:53:38 +0000
Message-ID: <380948.c2650306445@nixpkgs.nixlore.dev>
In-Reply-To: <380948@nixpkgs.nixlore.dev>
References: <380948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380948#issuecomment-2650306445
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my local machine, parallelisation reduces (real‐time) fixup duration for `linux-manual` from around 4 minutes to 30 seconds.

I haven’t looked at CPU and I/O wait times.
