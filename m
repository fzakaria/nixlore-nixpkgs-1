From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sun, 24 Nov 2024 02:48:15 +0000
Message-ID: <357774.c2495767803@nixpkgs.nixlore.dev>
In-Reply-To: <357774@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#issuecomment-2495767803
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa BTW, I believe that “various:” was more accurate than “treewide:” in this case – there’s no way this PR is going to fix all GCC 14 regressions across the tree (and we unnecessarily conflate changes that touch multiple packages with actual treewides, which has lead to miscommunications in the past).
