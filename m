From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.1.3
Date: Fri, 06 Dec 2024 19:30:30 +0000
Message-ID: <337548.c2524011771@nixpkgs.nixlore.dev>
In-Reply-To: <337548@nixpkgs.nixlore.dev>
References: <337548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337548#issuecomment-2524011771
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took the following steps and squashed.

- Used tag argument instead of rev as per #355973.
- Included cc libs for autoPatchelf. This may need more consideration as some parts of the source use `stdenv.cc.cc.libgcc or null` and others use `lib.getLib stdenv.cc.cc`.
- Added sourceProvenance to package's meta.
- Fixed pname to follow conventions.
- Added a symlink named AssetRipper in bin pointing to the main executable.
