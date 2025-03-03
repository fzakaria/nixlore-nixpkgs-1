From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 19:43:29 +0000
Message-ID: <386368.c2695378934@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2695378934
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My own attempt at a Limine installer just had the generation number (~~and maybe the build date?~~ Edit: the build date was in the comment ) as the label, and then the label as the comment, which is what appears to have been done here as well. 

More granular identification information in the bootspec would be nice, but this still works fine.
