From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.dirigera_platform: init at 2.6.4
Date: Mon, 25 Nov 2024 00:50:53 +0000
Message-ID: <350542.c2496465932@nixpkgs.nixlore.dev>
In-Reply-To: <350542@nixpkgs.nixlore.dev>
References: <350542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350542#issuecomment-2496465932
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.pkgs.dirigera should set `meta.broken = lib.versionOlder pydantic.version "2"`
