From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Wed, 24 Apr 2024 01:28:38 +0000
Message-ID: <301944.c2073809606@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2073809606
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vorporeal thanks for chiming in! Note that the description of the PR is misleading as what was added is the *option* to enable wayland suport but it is disabled by default. Users of the Nix package will not have wayland support enabled unless they explicitly opt to do that via an override.
