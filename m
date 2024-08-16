From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/chromium: revert having `programs.chromium.enable` insert `pkgs.chromium` into the system closure
Date: Fri, 16 Aug 2024 20:45:56 +0000
Message-ID: <334726.c2294221143@nixpkgs.nixlore.dev>
In-Reply-To: <334726@nixpkgs.nixlore.dev>
References: <334726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334726#issuecomment-2294221143
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use cases relating to a browser other than chromium directly... were not covered by this breaking change.

That's incorrect, that's what the .package option was for.
