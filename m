From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: allow nix-output-monitor to be optional
Date: Sun, 11 May 2025 07:27:33 +0000
Message-ID: <405648.r2831287059@nixpkgs.nixlore.dev>
In-Reply-To: <405648@nixpkgs.nixlore.dev>
References: <405648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405648#pullrequestreview-2831287059
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would not do that and remove it completely. I would also remove the part that update the path with the wrapper.

This way, we make it optional only if those dependencies are found (nvd, nom) by nh.
