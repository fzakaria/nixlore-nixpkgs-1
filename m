From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: propagate nss.tools from nss.dev
Date: Wed, 28 Aug 2024 05:45:34 +0000
Message-ID: <331229.c2314366541@nixpkgs.nixlore.dev>
In-Reply-To: <331229@nixpkgs.nixlore.dev>
References: <331229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331229#issuecomment-2314366541
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `meta.outputsToInstall` is only for environments (nix-env), not e.g. for nix-shell or normal builds.  And overall it hasn't caught on much, I think.
