From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init at unstable-2025-04-26
Date: Wed, 21 May 2025 11:54:38 +0000
Message-ID: <402112.c2897669257@nixpkgs.nixlore.dev>
In-Reply-To: <402112@nixpkgs.nixlore.dev>
References: <402112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402112#issuecomment-2897669257
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mitchmindtree I can't help with the AMD stuff, sorry. Once this PR is in, someone else will need to submit a separate PR to get it running on AMD.

`PermissionError: [Errno 13] Permission denied: '/var/lib/comfyui'` This means you need to create `/var/lib/comfyui` and give your user permission to access it.
