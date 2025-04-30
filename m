From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 22:40:09 +0000
Message-ID: <403106.c2843581951@nixpkgs.nixlore.dev>
In-Reply-To: <403106@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106#issuecomment-2843581951
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can't use lib.meta.availableOn for rocmPackages.clr because
> it only checks meta.platform for the package, but not for its transitive
> dependencies that are unavailable.
