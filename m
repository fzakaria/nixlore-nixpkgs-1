From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Fri, 21 Feb 2025 17:22:19 +0000
Message-ID: <383233.c2675130888@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#issuecomment-2675130888
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out‐of‐bounds reads and uninitialized accesses are security‐relevant. FWIW I think it would be fine for us to switch to the Git release branches since FFmpeg don’t put out point releases that often and it’s a CVE hotbed. Someone would still need to bump the branches though.
