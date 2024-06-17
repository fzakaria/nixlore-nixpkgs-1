From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 18:51:16 +0000
Message-ID: <317530.r2123664767@nixpkgs.nixlore.dev>
In-Reply-To: <317530@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#pullrequestreview-2123664767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can make this service much more lean with a dynamic user and statedir allocation, since it does not actually have relevant state that goes beyond its configuration.
