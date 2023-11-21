From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 21 Nov 2023 22:58:24 +0000
Message-ID: <268378.r1743293629@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#pullrequestreview-1743293629
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is concerning commits and their names.
This PR should be divided into 3 commits.
1. Adding yourself to maintainers should be it's own commit: ``maintainers: add fazo96``
2. The package itself should be it's own commit: ``comfyui: init at unstable-2023-11-19``
3. The NixOS module should be it's own commit: ``nixos/comfyui: init``

Please see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md for more details.
