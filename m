From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Mon, 05 May 2025 10:32:33 +0000
Message-ID: <404089.c2850575236@nixpkgs.nixlore.dev>
In-Reply-To: <404089@nixpkgs.nixlore.dev>
References: <404089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404089#issuecomment-2850575236
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can force install esbuild in the install phase, though it _should_ get pulled in as an [optional dependency](https://github.com/immich-app/immich/blob/37f5e6e2cb4a81b035d49fea54b6b9385b4e4197/server/package-lock.json#L17165) via vite.
