From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 10:38:31 +0000
Message-ID: <285660.c1926682706@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926682706
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if nothing works then buildFHSEnv would be the way to go

Since config changed in GUI is written to `config.xml`, it is better to migrate if `buildFHSEnv` allows changing the contents of the file.
