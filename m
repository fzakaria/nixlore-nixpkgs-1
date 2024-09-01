From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Thunderbird Beta and Nightly
Date: Sun, 01 Sep 2024 12:55:04 +0000
Message-ID: <338083.c2323328892@nixpkgs.nixlore.dev>
In-Reply-To: <338083@nixpkgs.nixlore.dev>
References: <338083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338083#issuecomment-2323328892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs tries to avoid packaging prerelease versions of software as much as possible as the maintenance burden on them is usually much higher because of early bugs and the higher release schedule. Since we already have mutliple variants of firefox there is no need to package beta/nightly.

This might be a good topic for an out of tree repo though.

Edit: eg https://github.com/nix-community/flake-firefox-nightly
