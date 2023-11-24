From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Avoid allocating intermediate attrset when parsing skeleton list
Date: Fri, 24 Nov 2023 04:56:06 +0000
Message-ID: <269559.c1825147097@nixpkgs.nixlore.dev>
In-Reply-To: <269559@nixpkgs.nixlore.dev>
References: <269559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269559#issuecomment-1825147097
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's not as nice for numbers as for string version, but I still think it is a fine style because it is closer to pattern matching, and pattern matching is good.

Maybe someone else will chime and and agree with you I'm being nuts :)
