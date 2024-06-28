From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixVersions.git`: Fix version and test it
Date: Fri, 28 Jun 2024 12:46:52 +0000
Message-ID: <323140.c2196829495@nixpkgs.nixlore.dev>
In-Reply-To: <323140@nixpkgs.nixlore.dev>
References: <323140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323140#issuecomment-2196829495
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nix
@ofborg build nixVersions.nix_2_18
@ofborg build nixVersions.nix_2_19
@ofborg build nixVersions.nix_2_20
@ofborg build nixVersions.nix_2_21
@ofborg build nixVersions.nix_2_22
@ofborg build nixVersions.nix_2_23
@ofborg build nixVersions.git
