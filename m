From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Wed, 01 May 2024 19:43:28 +0000
Message-ID: <308138.c2088999455@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2088999455
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the ofborg failure is due to it recursing infinitely into buildFreebsd. You can try fixing this with dontRecursIntoAttrs (?) or by simply removing buildFreebsd from the scope, though that would make it un-overridable. I have to log off for the day so good luck to whoever gets to this first :)
