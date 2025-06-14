From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: restore local sudo functionality
Date: Sat, 14 Jun 2025 19:47:34 +0000
Message-ID: <416616.r2928749797@nixpkgs.nixlore.dev>
In-Reply-To: <416616@nixpkgs.nixlore.dev>
References: <416616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416616#pullrequestreview-2928749797
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am against any change in `nixos-rebuild` that is not strictly bug fixes for now that `nixos-rebuild-ng` is default.

If we want to do it anyway I would add a warn if the old flag is used like `nixos-rebuild-ng` does.
