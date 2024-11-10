From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`.
Date: Sun, 10 Nov 2024 04:15:41 +0000
Message-ID: <324246.c2466577321@nixpkgs.nixlore.dev>
In-Reply-To: <324246@nixpkgs.nixlore.dev>
References: <324246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324246#issuecomment-2466577321
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do yarnConfigHook and yarnBuildHook support yarn v2 and up lockfiles?

No, they rely on the same `fetchYarnDeps` that was used by `mkYarnPackage`.

Here's an issue about that: https://github.com/NixOS/nixpkgs/issues/254369
