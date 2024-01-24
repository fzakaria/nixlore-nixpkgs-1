From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot `run-nixos-vm`: "version `GLIBC_2.38` not found".
Date: Wed, 24 Jan 2024 00:38:49 +0000
Message-ID: <281326.c1907152750@nixpkgs.nixlore.dev>
In-Reply-To: <281326@nixpkgs.nixlore.dev>
References: <281326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281326#issuecomment-1907152750
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to unset `LD_LIBRARY_PATH` environment variable. In my case it contains the path to pipewire's jack lib.
