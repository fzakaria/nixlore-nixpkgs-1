From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Mon, 12 Feb 2024 16:38:09 +0000
Message-ID: <288072.c1939111103@nixpkgs.nixlore.dev>
In-Reply-To: <288072@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#issuecomment-1939111103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't it better to just put the package as unfree? Because AFAIK it's kinda useless without the roms.

That doesn't matter for meta.license. I am sure there are other packages in nixpkgs which are marked as free but they are not very useful without some unfree addition. Still we should set the metadata correct.
