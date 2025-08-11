From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Mon, 11 Aug 2025 10:27:24 +0000
Message-ID: <419255.c3174122789@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3174122789
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aorith this is indeed an edge case I have not handled in my fetcher so far. I asked in the deno discord now what the logic behind it is, since the `.d.ts` file neither in a `x-typescript-types` response header, nor is it imported in the `fuse.esm.min.js` file.
