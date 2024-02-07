From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Wed, 07 Feb 2024 23:26:51 +0000
Message-ID: <286522.c1933108063@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1933108063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to compile literally everything, only the plasma and kde things and those are rather quick if you think about the size of them. The base qt frameworks are all already cached, especially the web things which take notorious long.
