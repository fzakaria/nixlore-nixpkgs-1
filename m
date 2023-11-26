From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Sun, 26 Nov 2023 11:03:12 +0000
Message-ID: <269415.c1826752824@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1826752824
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 269415` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 10 packages marked as broken and skipped:
> 148 packages failed to build:
> 82 packages built:

ffmpeg isn't building with this new version of libplacebo, this is what is causing all these failed builds. See https://trac.ffmpeg.org/ticket/10644.
