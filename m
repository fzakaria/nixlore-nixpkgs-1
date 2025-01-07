From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Tue, 07 Jan 2025 21:34:47 +0000
Message-ID: <366359.c2576264415@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2576264415
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `python3.12-fs` from latest staging (`941ebfc7e5355d439e3248e5c01b744760a89cd2`) works fine via `nix build` for me now (honestly probably was some other issue with my setup), as well as building `hatch` from [this pr targeting `staging-next`](https://github.com/NixOS/nixpkgs/pull/371743) via `nix build`.
