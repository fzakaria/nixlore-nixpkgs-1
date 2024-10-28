From: "gusgibbon" <gusgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Mon, 28 Oct 2024 12:09:58 +0000
Message-ID: <329527.rc1818949098@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815577098@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1818949098
X-GitHub-Login: gusgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix

Now that you mention it, I think you are right in that using multiple versions should just be done through nix. I'll rewrite to use the wrapping method when I have time.
