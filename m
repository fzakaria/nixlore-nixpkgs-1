From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.yoto-api: 1.24.3 -> 1.24.4
Date: Wed, 15 Jan 2025 14:15:26 +0000
Message-ID: <373807.c2592968928@nixpkgs.nixlore.dev>
In-Reply-To: <373807@nixpkgs.nixlore.dev>
References: <373807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373807#issuecomment-2592968928
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> python3.13-cdnninja-yoto> Checking manifests ./custom_components/yoto/manifest.json
> python3.13-cdnninja-yoto>   - yoto-api==1.24.2 not satisfied by version 1.24.3
> ```

@NickCao  Exactly. `yoto_ha` custom component must be in sync with `yoto-api` library. Please take a look at my PR here:
- https://github.com/NixOS/nixpkgs/pull/372489

I'll be glad if we could merge #372489, because currently the building of `yoto_ha` HA component is broken. Then we could close this PR.
