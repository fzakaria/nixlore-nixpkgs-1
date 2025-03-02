From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: support zstd and none as compression methods
Date: Sun, 02 Mar 2025 12:24:51 +0000
Message-ID: <376365.c2692707479@nixpkgs.nixlore.dev>
In-Reply-To: <376365@nixpkgs.nixlore.dev>
References: <376365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376365#issuecomment-2692707479
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does this – contrary to the commit message – change the default to zstd? It should remain xz probably to avoid breaking the setup of downstream users or at the very least have an addition to the changelog.

I'd prefer the changelog, and flipping the default to zstd. It's much faster than creating xz, and not as wasteful on disk space than just not compressing at all.
