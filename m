From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: use zstd-based kernel compression for 5.13+
Date: Fri, 31 May 2024 09:40:46 +0000
Message-ID: <310669.c2141622410@nixpkgs.nixlore.dev>
In-Reply-To: <310669@nixpkgs.nixlore.dev>
References: <310669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310669#issuecomment-2141622410
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to wait for this to be upstream.  I think it'd be fine to just stick with xz (or less efficient zstd) for older kernels and gradually transition to this with kernel updates.
