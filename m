From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 31 Oct 2023 19:39:12 +0000
Message-ID: <264621.c1787922076@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1787922076
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a log for the build failure of `intel-media-sdk`: [log.txt](https://github.com/NixOS/nixpkgs/files/13220691/log.txt)

As media SDK is only needed to support x86 CPUs we should only have oneVPL depend on it on x86_64. oneVPL itself should also be packaged for aarch64 as it may be used with intel dedicated graphics.
