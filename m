From: "ablearthy" <ablearthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode extension ms-dotnettools.csdevkit
Date: Sat, 20 Jan 2024 21:20:17 +0000
Message-ID: <270423.c1902267582@nixpkgs.nixlore.dev>
In-Reply-To: <270423@nixpkgs.nixlore.dev>
References: <270423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270423#issuecomment-1902267582
X-GitHub-Login: ablearthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems, it will be hard due to [this](https://github.com/microsoft/vscode-dotnettools/issues/225#issuecomment-1898869463).

UPD: after installation it tries to create `cache` folder inside extension folder (but it's read-only):
```
Error: ENOENT: no such file or directory, mkdir '/home/tux/.vscode/extensions/ms-dotnettools.csdevkit/cache'
```
