From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Tue, 18 Feb 2025 13:57:55 +0000
Message-ID: <383106.c2665797122@nixpkgs.nixlore.dev>
In-Reply-To: <383106@nixpkgs.nixlore.dev>
References: <383106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383106#issuecomment-2665797122
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the paths in the nginx config have been partially wrong since 2023 at least, so the nginx config changes definitely make sense to backport
