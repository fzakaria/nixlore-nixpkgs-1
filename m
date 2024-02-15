From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GitButler
Date: Thu, 15 Feb 2024 19:08:17 +0000
Message-ID: <288567.c1947004628@nixpkgs.nixlore.dev>
In-Reply-To: <288567@nixpkgs.nixlore.dev>
References: <288567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288567#issuecomment-1947004628
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think building from source is gonna be easy, precisely as we don't have https://github.com/NixOS/nixpkgs/issues/231513 done yet and this project uses pnpm workspaces. You can however wrap the Appimage though.
