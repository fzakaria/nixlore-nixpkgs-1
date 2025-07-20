From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atalkd: init
Date: Sun, 20 Jul 2025 21:19:59 +0000
Message-ID: <425554.r3036183782@nixpkgs.nixlore.dev>
In-Reply-To: <425554@nixpkgs.nixlore.dev>
References: <425554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425554#pullrequestreview-3036183782
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this new module needs to be added to `nixos/modules/module-list.nix`

Additionally, what happens if theres no interface specific config and the config file is empty? The daemon seems to run ok from my testing but should this raise a warning? Example:

```
{
  services.atalkd = {
    enable = true;
  };
}
```
