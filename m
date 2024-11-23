From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 07:32:40 +0000
Message-ID: <357113.c2495383171@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495383171
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is that:
A. They say that installing without Python/maturin is a thing you can do
B. There are a variety of reasons why you don't want Python to be installed, particularly for uv.
- at least on a surface level, I would be personally quite surprised if I installed uv and Python came bundled in even as a normal user. 
- uv can be used as a key component of build systems, and as mentioned, having Python installed is quite annoying for that use case. 
- using uv in shells can also be annoying for the same reason

Of course those can be worked around, but they can be quite annoying and difficult to understand. 

So, given that there is a reasonable way to package that avoids those problems, it makes sense to me to just avoid those problems.
