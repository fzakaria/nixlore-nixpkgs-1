From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] espanso: adding packages from espanso/hub as plugins
Date: Sat, 05 Jul 2025 16:07:00 +0000
Message-ID: <403156.c3039256919@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156#issuecomment-3039256919
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the update script to allow specifying the VCS tool for the `--commit-changes` flag. Currently, `git` and `jj` are supported. 

Fixed an issue with `jj` as the VCS where changes were incorrectly added to the previous commit during package updates.

Also ran the update script to update/add packages.
