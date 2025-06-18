From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: remove useless callPackage
Date: Wed, 18 Jun 2025 13:44:44 +0000
Message-ID: <417818.c2984284346@nixpkgs.nixlore.dev>
In-Reply-To: <417818@nixpkgs.nixlore.dev>
References: <417818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417818#issuecomment-2984284346
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pattern of `callPackage ({ }: ...) { };` is quite pointless - or I'm missing its purpose.

afaik it's used to create one more overriding interface. But it makes no use if input is an empty set.
