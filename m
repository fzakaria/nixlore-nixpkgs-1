From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Fri, 19 Jul 2024 20:00:36 +0000
Message-ID: <317927.c2240029341@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-2240029341
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are my thoughts on adding another builder,
I think there should be one builder that has the support for `deno`, `bun`, `yarn`, and etc called `buildNodePackage` as adding another builder is kinda adding a builder when instead you could combine it into one and keep it simple(kiss rule). but this would be good as if there is a new package manager you can just add support into the builder rather than creating a whole builder.
