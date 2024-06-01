From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_27: remove
Date: Sat, 01 Jun 2024 18:27:48 +0000
Message-ID: <316456.r2092155722@nixpkgs.nixlore.dev>
In-Reply-To: <316456@nixpkgs.nixlore.dev>
References: <316456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316456#pullrequestreview-2092155722
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reviewed too quick first time, just need to remove the 1_27 block from default.nix as well. Otherwise LGTM

```
# 1_27 can be built with the same builder as 1_30
  k3s_1_27 = common (
  ...
  ) extraArgs;
```
