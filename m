From: "nmittler" <nmittler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 18:27:37 +0000
Message-ID: <312273.c2115932810@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2115932810
X-GitHub-Login: nmittler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chewblacka 

> You need to update the hash. It's still set to the old 0.15.2 hash.

I'm trying to figure out how to discover the new hash. After reading https://ryantm.github.io/nixpkgs/builders/fetchers/, it sounded that the strategy is to let it error, and use the updated hash from the error. But if there's a better way, that's great
