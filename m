From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ly: services cannot find WAYLAND_DISPLAY or related variables after log in
Date: Fri, 30 May 2025 20:40:39 +0000
Message-ID: <407700.c2923438398@nixpkgs.nixlore.dev>
In-Reply-To: <407700@nixpkgs.nixlore.dev>
References: <407700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407700#issuecomment-2923438398
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> take a look at [this comment](https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2348783988). It may be related.

Indeed, applied the line on my config, ran the steps and the three services in question started successfully. Thank you.
