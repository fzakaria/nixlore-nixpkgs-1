From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] starsector: refactor, initial modding infrastructure
Date: Tue, 22 Apr 2025 23:11:34 +0000
Message-ID: <352214.rc2055007212@nixpkgs.nixlore.dev>
In-Reply-To: <352214.patch.70a427a3d9d0@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev> <352214.patch.70a427a3d9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214#discussion_r2055007212
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starsector/update.sh b/pkgs/by-name/st/starsector/update.sh

From examples I've found, it seems people tend to keep small update scripts such as these as inline strings in the package derivation, is there any reason why you did like this? Personally I have no issue with this choice though
