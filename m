From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: Add arg to allow private deps by using fetchurlBoot
Date: Thu, 26 Jun 2025 10:19:08 +0000
Message-ID: <338149.c3007973818@nixpkgs.nixlore.dev>
In-Reply-To: <338149@nixpkgs.nixlore.dev>
References: <338149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338149#issuecomment-3007973818
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be obvious to more knowledgeable people, but I don't see how this actually uses `fetchurlBoot`. It seems to use plain `builtins.fetchurl`, right?
