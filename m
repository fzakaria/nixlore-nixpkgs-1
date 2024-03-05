From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scala-cli fails to build projects when using the --jvm argument
Date: Tue, 05 Mar 2024 16:32:40 +0000
Message-ID: <287268.c1979173197@nixpkgs.nixlore.dev>
In-Reply-To: <287268@nixpkgs.nixlore.dev>
References: <287268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287268#issuecomment-1979173197
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you set java.enbale java.package?
another way is enable nix-ld
I dont think that downloading jdks is good way by using non-SystemPackageManager
