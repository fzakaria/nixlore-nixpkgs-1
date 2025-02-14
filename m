From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLinux: allows overriding the default defconfig file
Date: Fri, 14 Feb 2025 03:28:38 +0000
Message-ID: <380281.c2658183658@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281#issuecomment-2658183658
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial pr will cp the defconfig file to arch/$LinuxArch/configs directoy. And will evaluate to arch/x86_64/configs for x86_64 platform, this path should be fixed by arch/x86/configs.

The latest commit fix this by remove optional _x64 suffix. Maybe this commit can solve you problem. @cch000
