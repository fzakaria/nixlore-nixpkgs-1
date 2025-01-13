From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 22:27:29 +0000
Message-ID: <373364.c2588354244@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#issuecomment-2588354244
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observed this with openbsd, but there are many unmerged patches preventing the build from getting that far on staging right now. I'll try to come up with a better repro soon. Maybe try freebsd? The error messages were related to syscalls so maybe non-Linux is the sufficient condition.
