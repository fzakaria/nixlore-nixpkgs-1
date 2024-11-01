From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcommits: init at 0.18.0
Date: Fri, 01 Nov 2024 12:20:44 +0000
Message-ID: <352734.c2451786036@nixpkgs.nixlore.dev>
In-Reply-To: <352734@nixpkgs.nixlore.dev>
References: <352734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352734#issuecomment-2451786036
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mfw `bundix` doesn't output nixfmt-rfc-style compliant nix files...

This is a general problem with lockfile generators. I think current consensus is to keep these generated files as is, to reduce their file size
