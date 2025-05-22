From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/glance: glance-start-pre: install: invalid user 'glance'
Date: Thu, 22 May 2025 15:38:19 +0000
Message-ID: <409348.c2901698380@nixpkgs.nixlore.dev>
In-Reply-To: <409348@nixpkgs.nixlore.dev>
References: <409348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409348#issuecomment-2901698380
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> github:nixos/nixpkgs/nixos-unstable
> 
> Before: [d89fc19](https://github.com/NixOS/nixpkgs/commit/d89fc19e405cb2d55ce7cc114356846a0ee5e956) After: [2795c50](https://github.com/NixOS/nixpkgs/commit/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f)

Thanks, but unfortunately I still couldn't reproduce it :(

When I switched from your before revision to your after, I saw glance getting updated (0.8.1 -> 0.7.13), but nothing else relevant really and the service restarted successfully. Also on your before revision, the glance secret PR is already included, so it wasn't introduced between the 2 commits
