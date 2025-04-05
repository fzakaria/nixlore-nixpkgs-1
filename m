From: "bptato" <bptato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chawan: fix build on darwin
Date: Sat, 05 Apr 2025 21:57:55 +0000
Message-ID: <394941.c2781108501@nixpkgs.nixlore.dev>
In-Reply-To: <394941@nixpkgs.nixlore.dev>
References: <394941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394941#issuecomment-2781108501
X-GitHub-Login: bptato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, chawan doesn't use libseccomp on Linux either since <https://git.sr.ht/~bptato/chawan/commit/5c24b64fe5b242bdba68fe3d48489bed26b48eae>. Instead, it now loads filters directly through the seccomp syscall.
So you could also safely remove the libseccomp dependency on Linux.
