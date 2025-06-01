From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.horizon-eda
Date: Sun, 01 Jun 2025 12:09:45 +0000
Message-ID: <412776.c2927125586@nixpkgs.nixlore.dev>
In-Reply-To: <412776@nixpkgs.nixlore.dev>
References: <412776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412776#issuecomment-2927125586
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like #383432 just removed the dependency which is required for building the module.
