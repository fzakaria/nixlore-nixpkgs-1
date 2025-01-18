From: "Saeverix" <Saeverix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Sat, 18 Jan 2025 20:59:33 +0000
Message-ID: <374021.c2599926035@nixpkgs.nixlore.dev>
In-Reply-To: <374021@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#issuecomment-2599926035
X-GitHub-Login: Saeverix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall and @ddogfoodd I have resolved the comment. I also updated to 2025.1.1 while we are at it. Rebuilt successful without `oo7`, `glib` and `gtk3`, so I removed `buildInputs = [];` completely.
