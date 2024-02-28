From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add assertions for migration to `extraConfig`/`configPackages`
Date: Wed, 28 Feb 2024 00:09:05 +0000
Message-ID: <291946.c1967944511@nixpkgs.nixlore.dev>
In-Reply-To: <291946@nixpkgs.nixlore.dev>
References: <291946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291946#issuecomment-1967944511
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to look more carefully, but "deprecated" should be replaced by "removed". If the old ones don't work and it's an assert failure to use them it's not a deprecation.
