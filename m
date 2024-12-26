From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: fix STEP importer library not found
Date: Thu, 26 Dec 2024 21:22:34 +0000
Message-ID: <366654.c2563108184@nixpkgs.nixlore.dev>
In-Reply-To: <366654@nixpkgs.nixlore.dev>
References: <366654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366654#issuecomment-2563108184
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's weird, I haven't changed anything to do with the build literally just reinstated the postInstall step from prusa-slicer to move the library to the correct path. It seems that the build is broken on master regardless of these changes.
