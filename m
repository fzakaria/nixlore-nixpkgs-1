From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.periodiq: 0.12.1 -> 0.13.0
Date: Mon, 30 Dec 2024 20:53:50 +0000
Message-ID: <369382.r2525973241@nixpkgs.nixlore.dev>
In-Reply-To: <369382@nixpkgs.nixlore.dev>
References: <369382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369382#pullrequestreview-2525973241
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Rename the commit to `python3Packages.periodiq: 0.12.1 -> 0.13.0`
- Add
```nix
  nativeCheckInputs = [
    pytestCheckHook
    pytest-mock
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
```
