From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Fri, 18 Oct 2024 19:43:08 +0000
Message-ID: <348821.r2378836883@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#pullrequestreview-2378836883
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As previously mentioned, after https://github.com/NixOS/nixpkgs/pull/348821 we only need to provide a stable msedgedriver (and therefore we can also keep the derivation in by-name).

What about making it work with different architectures? Again feel free to ask for help when you get stuck, and a reference for that is in [dbeaver-bin](https://github.com/nixos/nixpkgs/blob/master/pkgs/by-name/db/dbeaver-bin/package.nix#L22-L42).
