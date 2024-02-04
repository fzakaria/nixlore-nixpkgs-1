From: "filips123" <filips123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sun, 04 Feb 2024 21:09:10 +0000
Message-ID: <263404.c1925914901@nixpkgs.nixlore.dev>
In-Reply-To: <263404@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#issuecomment-1925914901
X-GitHub-Login: filips123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In NixOS, the updates are done by opening PRs in this repository.

For PWAsForFirefox, the extension and the native versions should be mostly in sync, because otherwise, there might be incompatibilities between them. So, if possible, I would like all updates to this package would also get backported to the stable channels when they are released on the unstable. The [backporting criteria](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) say that updates for "services that would fail without up-to-date client software" can be backported, so I think this is also applicable to PWAsForFirefox.

If this is not possible, then users should be instructed to use this package from the unstable branch, so it's always up-to-date.

---

Also, should `mainProgram` in `meta` be set to `firefoxpwa`?
