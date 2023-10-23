From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{dj-rest-auth,drf-spectacular}: fix tests
Date: Mon, 23 Oct 2023 15:24:43 +0000
Message-ID: <262929.c1775454959@nixpkgs.nixlore.dev>
In-Reply-To: <262929@nixpkgs.nixlore.dev>
References: <262929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262929#issuecomment-1775454959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Netbox and Peering-Manager are affected by the PostgreSQL 15 ensureUsers regression.
