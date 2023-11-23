From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clj-kondo attempting to access graalvm-ce
Date: Thu, 23 Nov 2023 11:04:06 +0000
Message-ID: <269029.c1824231349@nixpkgs.nixlore.dev>
In-Reply-To: <269029@nixpkgs.nixlore.dev>
References: <269029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269029#issuecomment-1824231349
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built a copy of clj-kondo without the `disallowedReferences` and took a look at strings, but nothing jumps out at me.
> 
> https://gist.github.com/jcf/f2d5c84b4f23f78663bb2058397b857e

Ok, I think it is fair to just call `remove-references-to` in the resulting `clojure-lsp` binary.
