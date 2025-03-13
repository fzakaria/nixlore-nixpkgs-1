From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2525.2.0 -> 2025.3.2025031001
Date: Thu, 13 Mar 2025 19:00:30 +0000
Message-ID: <389539.c2722407332@nixpkgs.nixlore.dev>
In-Reply-To: <389539@nixpkgs.nixlore.dev>
References: <389539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389539#issuecomment-2722407332
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified with [a custom script](https://github.com/NixOS/nixpkgs/pull/384899#issuecomment-2683264488):

```
❯ ./pkgs.py ms-python.python
VSCode version: 1.98.1
Extension: ms-python.python, total versions found: 2153
Testing extension version: 2025.3.2025031001 with VSCode 1.98.1 (constraint: ^1.94.0-20240918)
Compatible version found for VSCode 1.98.1 -> Extension version: 2025.3.2025031001
Selected extension version: 2025.3.2025031001
```
