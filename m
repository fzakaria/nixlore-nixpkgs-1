From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: Remove dependency on e2fsprogs
Date: Wed, 02 Jul 2025 23:44:11 +0000
Message-ID: <420658.c3029694764@nixpkgs.nixlore.dev>
In-Reply-To: <420658@nixpkgs.nixlore.dev>
References: <420658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420658#issuecomment-3029694764
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~We just added `libarchive` support to `e2fsprogs` in https://github.com/NixOS/nixpkgs/pull/408333. Shouldn’t we just consider making it unconditional now? I’m not sure what the closure size difference is, but nothing in the tree turned it off.~~

Edit: Misread the PR, sorry.
