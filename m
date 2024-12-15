From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Sun, 15 Dec 2024 19:28:46 +0000
Message-ID: <365364.c2544013926@nixpkgs.nixlore.dev>
In-Reply-To: <365364@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364#issuecomment-2544013926
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting the log indicating the issue for easier googling:
```
ERROR:process_memory_range.cc(75)] read out of range
```
