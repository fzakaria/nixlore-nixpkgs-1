From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Wed, 04 Sep 2024 18:13:44 +0000
Message-ID: <337331.c2329694910@nixpkgs.nixlore.dev>
In-Reply-To: <337331@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#issuecomment-2329694910
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is a fhs variant planned for this? like [vscode-fhs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/vscode/generic.nix#L107)

It is a FHS build (which is why it's not being specified as working on Darwin.) It's shipped as an AppImage, not source, so we're not going to have the same flexibility in building it as vscode does.
