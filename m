From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 01:46:42 +0000
Message-ID: <312972.r2065214328@nixpkgs.nixlore.dev>
In-Reply-To: <312972@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#pullrequestreview-2065214328
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run:

```
nix shell nixpkgs/master#nixfmt-rfc-style -c nixfmt pkgs/by-name/be/bend/package.nix
```

Your commits should also be limited to:

```
maintainers: add k3yss
bend: init at 0.2.9
```

Please squash everything else
