From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-24.11] nixVersions.nix_2_26: init at 2.26.1
Date: Fri, 14 Feb 2025 00:43:07 +0000
Message-ID: <381909.c2658006799@nixpkgs.nixlore.dev>
In-Reply-To: <381909@nixpkgs.nixlore.dev>
References: <381909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381909#issuecomment-2658006799
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only difference from the original PR is that I had to remove the final commit deleting the overridden `libgit2`. This is because on 24.11 we have the older libgit2 which still needs the patch.
