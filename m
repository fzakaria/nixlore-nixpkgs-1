From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 18:35:58 +0000
Message-ID: <312273.c2115945928@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2115945928
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to figure out how to discover the new hash. After reading https://ryantm.github.io/nixpkgs/builders/fetchers/, it sounded that the strategy is to let it error, and use the updated hash from the error. But if there's a better way, that's great

Yes that's generally the way I do it. Just enter e.g. an empty hash `hash = "";` then build and when it errors it should tell you the correct hash to use.
