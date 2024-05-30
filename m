From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Thu, 30 May 2024 17:20:15 +0000
Message-ID: <277721.c2140350862@nixpkgs.nixlore.dev>
In-Reply-To: <277721@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#issuecomment-2140350862
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, `patchelf` doesn’t do anything to the dynamic libraries bundled with the Kotlin compiler. I think the reason is that those libraries only require glibc.
