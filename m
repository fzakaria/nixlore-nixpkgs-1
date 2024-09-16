From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 22:42:23 +0000
Message-ID: <336824.r2307955598@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#pullrequestreview-2307955598
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Most of this goes over my head, but the bits I do understand look like good changes. Thanks!

I'm a little unsure whether this will make updating downstream packages like `nexusmods-app` easier or harder, since we'll have to ensure that Avalonia is updated and kept in sync too.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
