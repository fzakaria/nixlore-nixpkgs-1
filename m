From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.22.1 -> 1.23.1
Date: Thu, 19 Dec 2024 14:23:09 +0000
Message-ID: <366517.r2514931316@nixpkgs.nixlore.dev>
In-Reply-To: <366517@nixpkgs.nixlore.dev>
References: <366517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366517#pullrequestreview-2514931316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wish, you can use the brand new `tag` argument of `fetchFromGitHub`:
```nix
tag = "v${version}";
```

Than, you can use it in the changelog: `changelog = "https://github.com/detachhead/basedpyright/releases/tag/${src.tag}";`
