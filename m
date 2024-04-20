From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonld-cli: init at 2.0.0
Date: Sat, 20 Apr 2024 07:37:51 +0000
Message-ID: <305378.rc1573195238@nixpkgs.nixlore.dev>
In-Reply-To: <305378@nixpkgs.nixlore.dev>
References: <305378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305378#discussion_r1573195238
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jsonld-cli/default.nix b/pkgs/tools/misc/jsonld-cli/default.nix

This should be moved to `pkgs/by-name`. Other paths it will not be included automatically without adding top-level references.
