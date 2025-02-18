From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Tue, 18 Feb 2025 13:40:39 +0000
Message-ID: <383106.c2665751815@nixpkgs.nixlore.dev>
In-Reply-To: <383106@nixpkgs.nixlore.dev>
References: <383106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383106#issuecomment-2665751815
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait do we really want to backport this, @niklaskorz @SuperSandro2000 ?
My pov would be that the change is too involved and the current module is not broken enough to ship this to stable users.
