From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] makes symlinks for wgpu-native library where odin expects
Date: Sun, 15 Dec 2024 23:36:11 +0000
Message-ID: <365445.c2544185783@nixpkgs.nixlore.dev>
In-Reply-To: <365445@nixpkgs.nixlore.dev>
References: <365445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365445#issuecomment-2544185783
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it's actually a little stickier. odin is checking for a specific version, but the version we build is, of course, different :\
