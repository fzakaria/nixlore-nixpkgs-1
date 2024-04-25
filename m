From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.2.2 -> 2.3.0
Date: Thu, 25 Apr 2024 13:06:59 +0000
Message-ID: <306749.c2077138741@nixpkgs.nixlore.dev>
In-Reply-To: <306749@nixpkgs.nixlore.dev>
References: <306749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306749#issuecomment-2077138741
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`torch` fails to build on darwin at the very end:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torch
error: opening directory '/nix/store/9mk1is95yy4yxbhhxxjpxw27r3ilbrbz-python3.12-torch-2.3.0-cxxdev': Operation not permitted
```
