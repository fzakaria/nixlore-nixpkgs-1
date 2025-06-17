From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: update to recent master due to upstream regressions
Date: Tue, 17 Jun 2025 22:32:09 +0000
Message-ID: <417650.c2982018601@nixpkgs.nixlore.dev>
In-Reply-To: <417650@nixpkgs.nixlore.dev>
References: <417650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417650#issuecomment-2982018601
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we need to comment out the `doInstallCheck=true;` and add a TODO: comment about re-enabling after we bump to next release.
