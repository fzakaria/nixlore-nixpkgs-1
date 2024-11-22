From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 17:02:41 +0000
Message-ID: <357113.r2455090105@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#pullrequestreview-2455090105
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See comment in the ruff package
https://github.com/NixOS/nixpkgs/pull/358029#pullrequestreview-2455075925

But same idea here, you're creating duplication and going astray of what upstream intends. This will cause issues further down the line.
