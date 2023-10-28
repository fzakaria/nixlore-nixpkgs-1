From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {turbo,kind}: fix -ldflags casing
Date: Sat, 28 Oct 2023 13:22:10 +0000
Message-ID: <262390.c1783808672@nixpkgs.nixlore.dev>
In-Reply-To: <262390@nixpkgs.nixlore.dev>
References: <262390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262390#issuecomment-1783808672
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlip I've got turbo failing to build on darwin (after this commit). 
Looking at this commit though, I don't think this is responsible for breakage.
I've tried updating turbo to 1.10.16, but I get some rust compile errors.
I'm tagging you just to let you know in case you have more time than me to investigate.
