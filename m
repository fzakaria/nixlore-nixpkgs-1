From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.1.7 -> 23.3.0, bump patches
Date: Thu, 30 Nov 2023 16:28:00 +0000
Message-ID: <265740.c1834110588@nixpkgs.nixlore.dev>
In-Reply-To: <265740@nixpkgs.nixlore.dev>
References: <265740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265740#issuecomment-1834110588
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens could you add a comment in default.nix describing what the OpenCL patch does? The patch itself isn't very obvious to me. Same for the cache dir patch, since this commit drops the original commit message from the patch file.
