From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.uncompyle6
Date: Tue, 29 Jul 2025 22:51:16 +0000
Message-ID: <425365.c3134297760@nixpkgs.nixlore.dev>
In-Reply-To: <425365@nixpkgs.nixlore.dev>
References: <425365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425365#issuecomment-3134297760
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build failure was in `xdis`, which was just updated in #428816 and now builds fine. Once the update [hits nixos-unstable](https://nixpk.gs/pr-tracker.html?pr=428816), could you check that it does fix `uncompyle6` for you?
