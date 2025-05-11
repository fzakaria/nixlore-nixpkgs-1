From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycorrhiza: Add darwin platform; modernize
Date: Sun, 11 May 2025 16:47:27 +0000
Message-ID: <405826.r2831446103@nixpkgs.nixlore.dev>
In-Reply-To: <405826@nixpkgs.nixlore.dev>
References: <405826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405826#pullrequestreview-2831446103
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds & runs for me, macos 12 x86_64.

FWIW you could expand it to just `lib.platforms.unix` unless you know it doesn't run on BSD for some reason.

Reviewed-by: risicle <risicle@users.noreply.github.com>
