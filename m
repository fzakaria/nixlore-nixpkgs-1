From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-vscode.cpptools fails with Error: EROFS: read-only file system, chmod
Date: Mon, 13 May 2024 19:26:11 +0000
Message-ID: <311425.c2108640565@nixpkgs.nixlore.dev>
In-Reply-To: <311425@nixpkgs.nixlore.dev>
References: <311425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311425#issuecomment-2108640565
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `chmod +x $out/share/vscode/extensions/ms-vscode.cpptools/bin/libc.so` to `postFixup` got me around this particular issue but now I'm running into https://github.com/microsoft/vscode-cpptools/issues/12237 which should be resolved by moving to 1.20.5
