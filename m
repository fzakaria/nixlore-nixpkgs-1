From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: flutter/dart: add android as `flutterTargetPlatform`
Date: Fri, 03 May 2024 11:52:38 +0000
Message-ID: <307983.c2092849273@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2092849273
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I had a look into [the androidenv build tools dependencies](https://github.com/NixOS/nixpkgs/blob/f112bff35de093908939d67b1b50231fb40b30b5/pkgs/development/mobile/androidenv/build-tools.nix#L7C123-L7C145) and noticed `nix build nixpkgs#pkgsi686Linux.ncurses5` does throw the error, I'll open a new Issue: #308784
