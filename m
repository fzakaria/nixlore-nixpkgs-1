From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: debase
Date: Sat, 20 Jul 2024 19:18:42 +0000
Message-ID: <317240.c2241266826@nixpkgs.nixlore.dev>
In-Reply-To: <317240@nixpkgs.nixlore.dev>
References: <317240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317240#issuecomment-2241266826
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled http-parser issue is easy to resolve. It is part of libgit2, but as demonstrated in the packages I provided above and in the linked (closed) PR, you can use nixpkgs' libgit2 instead, which is up to date and no longer uses http-parser.

I agree the lack of license is still an issue, though.
