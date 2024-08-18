From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Sun, 18 Aug 2024 16:56:00 +0000
Message-ID: <328472.rc1721020391@nixpkgs.nixlore.dev>
In-Reply-To: <328472.patch.acf5ebfcbc3d@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.patch.acf5ebfcbc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1721020391
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix

Does this support structured secrets?  `genJqSecretsReplacementSnippet` supports that in https://github.com/NixOS/nixpkgs/pull/325217.  See that PR for more info about what is structured secrets.
