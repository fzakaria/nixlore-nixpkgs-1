From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.19, refactor
Date: Fri, 12 Jan 2024 10:12:55 +0000
Message-ID: <280465.c1888809808@nixpkgs.nixlore.dev>
In-Reply-To: <280465@nixpkgs.nixlore.dev>
References: <280465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280465#issuecomment-1888809808
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would happen if gamescope bumped its minimum wlroots version while we are still at 0.17.0? I assume it would just use the submodule now. This would be something we would need to pay attention to when updating this package in the future. Maybe we can stop Meson from using the wlroots submodule altogether?
