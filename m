From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Downgrade Go to 1.22 until upstream supports 1.23
Date: Wed, 16 Oct 2024 00:22:12 +0000
Message-ID: <348925.r2370899855@nixpkgs.nixlore.dev>
In-Reply-To: <348925@nixpkgs.nixlore.dev>
References: <348925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348925#pullrequestreview-2370899855
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer setting `buildGoModule = buildGo122Module` at the `callPackage` site.
