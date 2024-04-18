From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.130.7 -> 0.131.6
Date: Thu, 18 Apr 2024 15:38:11 +0000
Message-ID: <304907.c2064276238@nixpkgs.nixlore.dev>
In-Reply-To: <304907@nixpkgs.nixlore.dev>
References: <304907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304907#issuecomment-2064276238
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how about binaries downloaded by zed itself? should they not work for now? I have an error about nix-ld not being configured, but it is configured and manually running the binaries works.

I don't think anyone has really looked into those. I have overridden all language servers with paths to manually installed ones in my config. But yes, they mostly do not work (a few standalone static binaries happen to work, such as taplo).
