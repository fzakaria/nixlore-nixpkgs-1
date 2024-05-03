From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.88.1 -> 1.89.0
Date: Fri, 03 May 2024 16:34:59 +0000
Message-ID: <308821.c2093366733@nixpkgs.nixlore.dev>
In-Reply-To: <308821@nixpkgs.nixlore.dev>
References: <308821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308821#issuecomment-2093366733
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checking, are the pipelines supposed to fail with the unfree flag when releasing a new version of Vscode to nixpkgs?
```
error: Package ‘vscode-1.89.0’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-m1-44911207/pkgs/applications/editors/vscode/vscode.nix:85 has an unfree license (‘unfree’), refusing to evaluate.
```
[source](https://logs.ofborg.org/?attempt_id=dbd9c372-a1b5-4ec9-8db6-e8d4bf02e5f9&key=nixos%2Fnixpkgs.308821)
