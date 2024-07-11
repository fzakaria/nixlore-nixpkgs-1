From: "MartinNikov" <MartinNikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Thu, 11 Jul 2024 18:02:06 +0000
Message-ID: <289422.c2223556584@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-2223556584
X-GitHub-Login: MartinNikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same issues as @colemickens, but I could eliminate them by examining @veehaitch's solution. The problem is that `workDir` and the default state directory are incompatible. The fix is to create a new state directory and set `workDir` to point to it.
