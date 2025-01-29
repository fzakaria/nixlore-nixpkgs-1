From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 13:06:48 +0000
Message-ID: <377743.c2621588817@nixpkgs.nixlore.dev>
In-Reply-To: <377743@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#issuecomment-2621588817
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good idea! Perhaps we can automatically create this meta-plugin by filtering plugins by amount of stars (new updater fetches that)?

IMO this is way too overkilled. Let's add the one we find the most important and go with that.



> Also, this should include `meta.description` for possibly confused search.nixos.org users

Good point ! Done.
