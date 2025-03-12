From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] electron: bump default version from 33 to 34
Date: Wed, 12 Mar 2025 19:43:48 +0000
Message-ID: <389203.c2718924788@nixpkgs.nixlore.dev>
In-Reply-To: <389203@nixpkgs.nixlore.dev>
References: <389203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389203#issuecomment-2718924788
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we haven't backported my electron-bin wrapper PR yet, packages using electron-fuses will break if we merge this (which are probably what we're seeing fail)
