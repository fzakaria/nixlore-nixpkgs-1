From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: fix GTK4 paths
Date: Fri, 20 Dec 2024 11:16:28 +0000
Message-ID: <366578.c2556799447@nixpkgs.nixlore.dev>
In-Reply-To: <366578@nixpkgs.nixlore.dev>
References: <366578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366578#issuecomment-2556799447
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This double wraps the binary. We should set `dontWrapGApps = true` and modify the current wrapper like so in order to reuse the arguments from the hook

ah, good catch @getchoo, thanks! pushed a fix
