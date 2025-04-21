From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] your_spotify: fix broken symlinks
Date: Mon, 21 Apr 2025 15:27:50 +0000
Message-ID: <382320.c2818790048@nixpkgs.nixlore.dev>
In-Reply-To: <382320@nixpkgs.nixlore.dev>
References: <382320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382320#issuecomment-2818790048
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those links are only created because the upstream project uses workspaces. Since you're building client and server independently, there is no need to keep those symlinks. I think removing them is better.
