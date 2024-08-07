From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] databricks-cli: Init at 0.227.0
Date: Wed, 07 Aug 2024 09:11:39 +0000
Message-ID: <332946.rc1706665264@nixpkgs.nixlore.dev>
In-Reply-To: <332946.rc1706659136@nixpkgs.nixlore.dev>
References: <332946@nixpkgs.nixlore.dev> <332946.rc1706659136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332946#discussion_r1706665264
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-cli/default.nix b/pkgs/development/python-modules/databricks-cli/default.nix

Oh ... Thanks, I should have checked dependencies on `python3Packages.databricks-cli`. I will then not remove it.
