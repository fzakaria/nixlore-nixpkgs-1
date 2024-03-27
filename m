From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Wed, 27 Mar 2024 14:38:19 +0000
Message-ID: <289340.c2022940481@nixpkgs.nixlore.dev>
In-Reply-To: <289340@nixpkgs.nixlore.dev>
References: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340#issuecomment-2022940481
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be related to https://github.com/NixOS/nixpkgs/issues/247555?

The hook uses `PYTHONPATH`, sounds plausible.
