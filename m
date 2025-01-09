From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Thu, 09 Jan 2025 22:05:26 +0000
Message-ID: <334680.c2581330880@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-2581330880
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i keep seeing (and writing) more nix code that would benefit from this so much - these `settings` type options we use in nixos (and beyond) really need something like this... and the documentation for this looks pretty good to me

cc @artemist because of how much they [could benefit from this](https://github.com/nixos-bsd/nixbsd/blob/8acfedff2318f4abaa99bdd2bd8cb3505ce3d854/modules/config/user-class.nix#L99)
