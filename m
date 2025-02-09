From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Sun, 09 Feb 2025 10:39:54 +0000
Message-ID: <380446.c2646169991@nixpkgs.nixlore.dev>
In-Reply-To: <380446@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#issuecomment-2646169991
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file that is fetched is the pytorch model.

I tried to prefetch it, but the model itself wants to load some extra metadata from the huggingface repo that was not part of the model file.

There might be a way to do this, but I don't know enough to actually do it.
