From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sunshine: add autoStart attr
Date: Fri, 26 Apr 2024 11:14:14 +0000
Message-ID: <306761.c2079184568@nixpkgs.nixlore.dev>
In-Reply-To: <306761@nixpkgs.nixlore.dev>
References: <306761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306761#issuecomment-2079184568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There wasn't really a need for this change. You can could just override the attribute to an empty list with mkForce.
