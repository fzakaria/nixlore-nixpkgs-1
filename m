From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{bower,bower2nix}, fetchbower, buildBowerComponents: drop
Date: Fri, 28 Jun 2024 17:34:24 +0000
Message-ID: <322683.r2148607272@nixpkgs.nixlore.dev>
In-Reply-To: <322683@nixpkgs.nixlore.dev>
References: <322683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322683#pullrequestreview-2148607272
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

i think it would be better to mark these as deprecated for a while as opposed to immediate removal - since even if nothing in-tree depends on these, we may have downstream consumers still

i'd recommend this last until (and finally removed) in 25.04, as it would give stable users a heads up during the lifecycle of 24.11
