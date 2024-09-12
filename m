From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Thu, 12 Sep 2024 08:38:24 +0000
Message-ID: <341147.c2345638120@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2345638120
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually happens when using flutter from `nix shell` instead of creating a dev shell and `nix develop`ing into it
