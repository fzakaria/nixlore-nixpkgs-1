From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Sat, 01 Mar 2025 09:04:41 +0000
Message-ID: <385706.r2652357205@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#pullrequestreview-2652357205
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commit message should start with "llvmPackages_20.libc-full:", because "llvmPackages.libc" doesn't exist and means OfBorg does the wrong thing.
