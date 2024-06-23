From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove --preserve-env in sudo
Date: Sun, 23 Jun 2024 11:36:11 +0000
Message-ID: <321771.c2184953544@nixpkgs.nixlore.dev>
In-Reply-To: <321771@nixpkgs.nixlore.dev>
References: <321771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321771#issuecomment-2184953544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't this expose the pass env in the exec args and be displayed in programs like htop?

Why can't they implement this simple feature? This could be done in a few lines shell script.
