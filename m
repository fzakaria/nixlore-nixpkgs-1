From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 04 Jul 2024 14:58:12 +0000
Message-ID: <272380.c2209182744@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2209182744
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freenet is mad about reproducible archives, disabling them fixes the build. I'll look into a good way of going about this (docs/UX wise). Obviously I'm not gonna do it by default, freenet is the only package that broke with the introduction of reproducible archives.

doesn't your log says openjfx has been built successfully? I've reverted the perl changes for now (EDIT: openjfx indeed requires perl, but only when building webkit)
