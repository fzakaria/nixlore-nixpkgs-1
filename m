From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen-pipe: 0.1.48 -> 0.2.58
Date: Sun, 23 Feb 2025 22:08:49 +0000
Message-ID: <384611.c2677141469@nixpkgs.nixlore.dev>
In-Reply-To: <384611@nixpkgs.nixlore.dev>
References: <384611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384611#issuecomment-2677141469
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I have actually read the code where the error was thrown and it was missing xcodebuild. Hopefully adding `xcbuild` fixes the issue.
