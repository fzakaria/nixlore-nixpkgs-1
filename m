From: "cornerman" <cornerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package jetbrains.idea-community installs wrong version
Date: Sat, 20 Jan 2024 13:29:04 +0000
Message-ID: <281648.c1902094405@nixpkgs.nixlore.dev>
In-Reply-To: <281648@nixpkgs.nixlore.dev>
References: <281648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281648#issuecomment-1902094405
X-GitHub-Login: cornerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 I just tried, and it still does the same thing. It downloads idea-community labelled as version `2023.3.2`. But when running `idea-community --version`, I get `2023.2.2`. Anything else that I can try? I can reproduce the same inside a nix-shell.
