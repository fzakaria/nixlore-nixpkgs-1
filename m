From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torchtnt-nightly: init at 2024.8.1
Date: Sun, 02 Feb 2025 22:34:44 +0000
Message-ID: <378943.c2629590260@nixpkgs.nixlore.dev>
In-Reply-To: <378943@nixpkgs.nixlore.dev>
References: <378943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378943#issuecomment-2629590260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally we don't add pre releases of software. Why do we need this?

It is needed in #376129, https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2629433948.
As the package exists on Pypi, it felt more appropriate to add this "nightly" version instead of bumping the existing package to an arbitrary commit.
