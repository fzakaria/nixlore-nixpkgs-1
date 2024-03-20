From: "j1nxie" <j1nxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Wed, 20 Mar 2024 02:38:00 +0000
Message-ID: <297152.c2008580927@nixpkgs.nixlore.dev>
In-Reply-To: <297152@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#issuecomment-2008580927
X-GitHub-Login: j1nxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

squashed the two commits, and changed the commit message to the PR title!

i also changed a bit of the wording, please tell me if `meta.description` fits better now!

added `meta.platforms` and excluded `darwin` as i don't believe this builds on darwin - or at least the original repository does not mention anything about darwin.

thanks for the review, please tell me if there is anything else i need to fix.
