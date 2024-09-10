From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 7.9.1 -> 8.0.11 + fix build
Date: Tue, 10 Sep 2024 19:08:46 +0000
Message-ID: <341002.c2341810468@nixpkgs.nixlore.dev>
In-Reply-To: <341002@nixpkgs.nixlore.dev>
References: <341002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341002#issuecomment-2341810468
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a bit early to give up on source builds.

Totally agree with you. I've spend two hours investigating but didn't find something helpful. So as plan B, we have this option.

I didn't bisect but I tried to build Limine in a nix shell which also failed. I added verbose output into multiple parts of the build system/various shell scripts, but nothing insightful yet. 

I'm very happy for any better solution. Unfortunately, I can't put more time into this at the moment.
