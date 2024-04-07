From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.zip: Don't check
Date: Sun, 07 Apr 2024 10:36:45 +0000
Message-ID: <302306.c2041416129@nixpkgs.nixlore.dev>
In-Reply-To: <302306@nixpkgs.nixlore.dev>
References: <302306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302306#issuecomment-2041416129
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that makes sense 👍  I guess upstream could fix this eventually by only generating path names that are valid on macOS.

Just moved it to `configuration-darwin.nix` ✅
