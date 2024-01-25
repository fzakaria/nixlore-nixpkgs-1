From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: init at 2024-01-22
Date: Thu, 25 Jan 2024 17:24:47 +0000
Message-ID: <283651.c1910665285@nixpkgs.nixlore.dev>
In-Reply-To: <283651@nixpkgs.nixlore.dev>
References: <283651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283651#issuecomment-1910665285
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general if building from source is not too hard, it is considered preferred in Nixpkgs. And under the current policy the main Hydra doesn't touch the CUDA binary downloads, which would be another point in favour of a source build.

So yes, I will be grateful if you try!
