From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahconsole: init at 0.1.3
Date: Mon, 12 Aug 2024 12:56:11 +0000
Message-ID: <333748.c2283913085@nixpkgs.nixlore.dev>
In-Reply-To: <333748@nixpkgs.nixlore.dev>
References: <333748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333748#issuecomment-2283913085
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and I've just noticed: You need to package you app under `pkgs/by-name` so it can be build (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) Otherwise looks good :+1:
