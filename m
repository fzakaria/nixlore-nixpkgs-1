From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocl: fix update script
Date: Sun, 20 Apr 2025 08:36:23 +0000
Message-ID: <373537.c2817064394@nixpkgs.nixlore.dev>
In-Reply-To: <373537@nixpkgs.nixlore.dev>
References: <373537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373537#issuecomment-2817064394
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wegank!, there's no need for an update, unless it is failing to build.

Ideally we would use a release tag, but we specifically changed to a unstable git commit as LLVM 19 support wasn't in a release version.
