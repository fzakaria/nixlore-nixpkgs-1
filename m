From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Mon, 30 Dec 2024 14:23:41 +0000
Message-ID: <369346.c2565548004@nixpkgs.nixlore.dev>
In-Reply-To: <369346@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#issuecomment-2565548004
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. I thought that, since Anytype is a proprietary application, the build will not be cached by Hydra, right? That would mean that we would force every user to compile the entirety of Anytype themselves each update. If that is the case, I am not sure if the source Anytype version should entirely replace the existing binary package. Maybe we should create a new package, something like `anytype` and `anytype-bin`, then?
