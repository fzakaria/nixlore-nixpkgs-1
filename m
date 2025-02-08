From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: modernize
Date: Sat, 08 Feb 2025 13:24:52 +0000
Message-ID: <380357.c2645593001@nixpkgs.nixlore.dev>
In-Reply-To: <380357@nixpkgs.nixlore.dev>
References: <380357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380357#issuecomment-2645593001
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be worth depreciating or removing this if there is no longer any upstream maintenance. for one, it seems like the `fetchFromGitHub` doesn't work if the derivation is using `tag`.
