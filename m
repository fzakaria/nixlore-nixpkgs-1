From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: pin boost183 and allow implicit-function-declaration to fix build
Date: Wed, 15 Jan 2025 09:39:59 +0000
Message-ID: <373889.c2592136795@nixpkgs.nixlore.dev>
In-Reply-To: <373889@nixpkgs.nixlore.dev>
References: <373889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373889#issuecomment-2592136795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build with 1.86 because a deprecated leaf() method got removed and all-packages.nix  revealed that as the next lower version.
