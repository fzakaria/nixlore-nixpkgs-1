From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: support zstd and none as compression methods
Date: Sun, 02 Mar 2025 12:09:23 +0000
Message-ID: <376365.c2692701604@nixpkgs.nixlore.dev>
In-Reply-To: <376365@nixpkgs.nixlore.dev>
References: <376365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376365#issuecomment-2692701604
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does this – contrary to the commit message – change the default to zstd? It should remain xz probably to avoid breaking the setup of downstream users or at the very least have an addition to the changelog.
