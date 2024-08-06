From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Tue, 06 Aug 2024 06:27:41 +0000
Message-ID: <315672.c2270482192@nixpkgs.nixlore.dev>
In-Reply-To: <315672@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#issuecomment-2270482192
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed up some changes
- Got these extensions to build on darwin with some compatibility changes to `buildGhidraExtension`
- Removed use of mitmCache as these extensions do not need to download dependencies

Thanks again, hope to have this merged soon :)
