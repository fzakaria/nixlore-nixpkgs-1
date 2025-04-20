From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plain string is valid submodule definition
Date: Sun, 20 Apr 2025 16:30:33 +0000
Message-ID: <352243.c2817244658@nixpkgs.nixlore.dev>
In-Reply-To: <352243@nixpkgs.nixlore.dev>
References: <352243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352243#issuecomment-2817244658
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this and it's indeed very confusing behaviour. Luckily in my case it was only `"/dev/null"`.

Strings should never be considered a "path to module to automagically import" IMHO.

I could see the case for a path being considered a submodule but would it really that much to ask for to just explicitly `import` the path in that case?
