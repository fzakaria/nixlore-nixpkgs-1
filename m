From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: 330 -> 331
Date: Sun, 29 Dec 2024 20:28:52 +0000
Message-ID: <368886.r2525001854@nixpkgs.nixlore.dev>
In-Reply-To: <368886@nixpkgs.nixlore.dev>
References: <368886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368886#pullrequestreview-2525001854
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you try adding `versionCheckHook` (see `typst/package.nix` for an example) ?

Also, for `meta`:
- remove `with lib;`,
- Add `changelog = "https://cockpit-project.org/blog/cockpit-${finalAttrs.version}.html";

I haven't looked at the module.
