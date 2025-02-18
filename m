From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Tue, 18 Feb 2025 13:56:25 +0000
Message-ID: <383106.c2665793208@nixpkgs.nixlore.dev>
In-Reply-To: <383106@nixpkgs.nixlore.dev>
References: <383106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383106#issuecomment-2665793208
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without these changes, Mobilizon is semi broken on NixOS 24.11 too, which already ships nginx 1.26 (and thus is incompatible with Mobilizon's media proxy)
