From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: disable incompatible hardening options in cpu bit size cross
Date: Sun, 25 Aug 2024 08:24:44 +0000
Message-ID: <335023.c2308730071@nixpkgs.nixlore.dev>
In-Reply-To: <335023@nixpkgs.nixlore.dev>
References: <335023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335023#issuecomment-2308730071
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important @Ericson2314 has a look at the lib changes before this goes in.  I'm not sure myself whether it makes sense to try to map between 64-bit and 32-bit triples, because there could be multiple sensible options.
