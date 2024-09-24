From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pin current versions too in names of language related packages
Date: Tue, 24 Sep 2024 09:07:42 +0000
Message-ID: <344160.c2370704865@nixpkgs.nixlore.dev>
In-Reply-To: <344160@nixpkgs.nixlore.dev>
References: <344160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344160#issuecomment-2370704865
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i specified `llvmPackages_18.clangWithLibcAndBasicRtAndLibcxx` by mistake, and ran `nix-direnv-reload` and it ran fine with `clang --version` showing `18.1.8`.

so, it seems the problem is only in listing on the search results on web.
