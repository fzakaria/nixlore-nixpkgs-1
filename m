From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base16-builder: Migrate to buildNpmPackage
Date: Tue, 18 Mar 2025 01:02:47 +0000
Message-ID: <354449.c2731308635@nixpkgs.nixlore.dev>
In-Reply-To: <354449@nixpkgs.nixlore.dev>
References: <354449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354449#issuecomment-2731308635
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst `buildNpmPackage` requires a `package-lock.json` in order to function, which the [upstream code lacks](https://github.com/base16-builder/base16-builder).

the builder suggested that you can vendor a `package-lock.json`, which is why the PR contains this file.
