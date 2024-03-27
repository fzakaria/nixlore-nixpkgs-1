From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Battery drains quickly in s2idle sleep mode
Date: Wed, 27 Mar 2024 17:49:59 +0000
Message-ID: <299464.c2023418984@nixpkgs.nixlore.dev>
In-Reply-To: <299464@nixpkgs.nixlore.dev>
References: <299464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299464#issuecomment-2023418984
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli @Kloenk btw, is there any reason why the `version` in systemd is not in the attributes of the derivation? It makes it hard to override it with `overrideAttrs` to test a different version of systemd. (apparently, 255.4 fixes, at least partially, the bug, see discussion in https://github.com/systemd/systemd/issues/29938)
