From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libbytesize
Date: Wed, 02 Apr 2025 13:18:36 +0000
Message-ID: <384581.c2772542431@nixpkgs.nixlore.dev>
In-Reply-To: <384581@nixpkgs.nixlore.dev>
References: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581#issuecomment-2772542431
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I'm not sure why this package isn't built with the regular `buildPythonPackage` infrastructure but that's probably not worth pulling on further, a 'workaround' of compiling in the `postInstall` phase sounds fine to me)

Okay cool, I'll open a pr for this now 👍 
I'm not sure too but when I checked the source I think it might be due to the fact that it's a mix of C and python.
