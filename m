From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: add packageJSON attribute to make npmDeps rebuild
Date: Fri, 02 May 2025 02:30:18 +0000
Message-ID: <403450.c2846184640@nixpkgs.nixlore.dev>
In-Reply-To: <403450@nixpkgs.nixlore.dev>
References: <403450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403450#issuecomment-2846184640
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, but are there projects that `fetchNpmDeps` works fine on that `importNpmLock` does not? I don’t like the idea of adding needless hacks on top of a FOD when a better solution exists. (It makes sense for Go because there isn’t a one-size-fits-all solution like `importNpmLock` or `importCargoLock`.)
