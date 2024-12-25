From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: Fix patch to work under GCC 14
Date: Wed, 25 Dec 2024 13:51:40 +0000
Message-ID: <368014.c2561899818@nixpkgs.nixlore.dev>
In-Reply-To: <368014@nixpkgs.nixlore.dev>
References: <368014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368014#issuecomment-2561899818
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, trust-store is still borked. Let's just try a single package then:

@ofborg build lomiri.lomiri-indicator-network
