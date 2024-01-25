From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Thu, 25 Jan 2024 11:55:32 +0000
Message-ID: <273875.c1910032298@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-1910032298
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this precise problem while also trying to package `redumper` myself yesterday and running into a brick wall. 

The issue linked by @hmenke suggests specifying the includes manually, but I wouldn't know how to do that on NixOS (and with my extremely minimal cmake/gcc/clang knowledge). Did you manage to get this working @Whovian9369? Is there anything @superg can do to help us with this?
