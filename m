From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: keep VERSION in header file
Date: Thu, 03 Apr 2025 09:48:27 +0000
Message-ID: <395689.c2775125000@nixpkgs.nixlore.dev>
In-Reply-To: <395689@nixpkgs.nixlore.dev>
References: <395689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395689#issuecomment-2775125000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `leaveDotGit = true` is still a bit risky, incidentally in terms of determinism/reproducibility?  https://github.com/NixOS/nixpkgs/issues/8567
