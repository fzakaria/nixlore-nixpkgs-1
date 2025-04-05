From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.12.1 -> 8.13.0
Date: Sat, 05 Apr 2025 09:24:34 +0000
Message-ID: <396200.c2780628904@nixpkgs.nixlore.dev>
In-Reply-To: <396200@nixpkgs.nixlore.dev>
References: <396200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396200#issuecomment-2780628904
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break cmake currently.

We need to backport https://gitlab.kitware.com/cmake/cmake/-/commit/1b0c92a3a1b782ff3e1c4499b6ab8db614d45bcd
