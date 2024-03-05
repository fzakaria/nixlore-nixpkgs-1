From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Tue, 05 Mar 2024 20:18:18 +0000
Message-ID: <293498.c1979565570@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#issuecomment-1979565570
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [`fetchzip`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix) I wonder if that could be changed or creating a similar fetcher, e.g. `fetchdmgpkg` would be more? helpful than the unpack-dmg-pkg hook? 🤔
