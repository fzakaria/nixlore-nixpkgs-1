From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 09:08:02 +0000
Message-ID: <337521.c2314763459@nixpkgs.nixlore.dev>
In-Reply-To: <337521@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#issuecomment-2314763459
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested `init`, `generate`, `validate`, `format`, `migrate` and it seems to work fine, apart from:
> 
>     * It thinks the version of prisma is 0.0.0
> 
>     * I get this while trying to run generate: `Error: Command failed with exit code 127: npm i prisma@0.0.0 -D --silent` (but I assume this is expected)
> 
>     * It reports the version is out of date. Should we disable version checks?

Is this fixed now that you are patching the `package.json`?
