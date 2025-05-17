From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild-structured-log-viewer: 2.2.476 -> 2.2.490
Date: Sat, 17 May 2025 21:02:39 +0000
Message-ID: <407685.c2888582546@nixpkgs.nixlore.dev>
In-Reply-To: <407685@nixpkgs.nixlore.dev>
References: <407685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407685#issuecomment-2888582546
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@js6pak if the file is indeed not formatted (didn't check, I'm on mobile), then you can make a new branch, format the file and commit that, and then cherry pick the commit from this branch.

You can then maybe also remove that weird `rec`.
