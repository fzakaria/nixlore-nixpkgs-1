From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapian: 1.4.25 -> 1.4.26
Date: Sun, 21 Jul 2024 18:36:40 +0000
Message-ID: <328656.c2241737361@nixpkgs.nixlore.dev>
In-Reply-To: <328656@nixpkgs.nixlore.dev>
References: <328656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328656#issuecomment-2241737361
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `python3Packages.xapian` because it sources its version number from this package but the hash isn't updated by the updater.
