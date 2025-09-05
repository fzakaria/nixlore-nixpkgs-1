From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: add lockdownByDefault option
Date: Fri, 05 Sep 2025 11:42:30 +0000
Message-ID: <377958.c3258056098@nixpkgs.nixlore.dev>
In-Reply-To: <377958@nixpkgs.nixlore.dev>
References: <377958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377958#issuecomment-3258056098
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a think about the approach here, and wrote some thoughts at https://hedgedoc.grimmauld.de/s/X2Fg3qRZv#

The TL;DR: this approach is flawed. While i still want to achieve the original goal, we might have to rethink some of our internal systemd structuring before we can actually get there.
