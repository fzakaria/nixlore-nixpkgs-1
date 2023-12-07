From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Thu, 07 Dec 2023 12:17:13 +0000
Message-ID: <267434.c1845240752@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1845240752
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I will patch 9.10.0 to include the `git` binary from nixpkgs so we don’t have to perform this workaround.

I’m currently struggling to fix the UI so that it shows the correct version being used, but it’s a detail. I might fix this in a separate PR. When 9.10.0 will be released, tweaking this setting won’t have any effect, since it will always use the `git` binary from nix no matter what you choose.
