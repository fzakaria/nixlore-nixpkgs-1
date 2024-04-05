From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stem: init at 1.8.2
Date: Fri, 05 Apr 2024 02:17:36 +0000
Message-ID: <301559.c2038637811@nixpkgs.nixlore.dev>
In-Reply-To: <301559@nixpkgs.nixlore.dev>
References: <301559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301559#issuecomment-2038637811
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy It can be used as a standalone package and python library for flexibility we can do both but i use it as a standalone.

1. if you want it to be ony used as an executable application, you can just add it to by-name

2. if you want to use it as python library then you need to add it to pkgs/development/python-modules/ and imported in pkgs/top-level/python-packages

if we want both, then we need to do option 2 and in by-name use [toApplication](https://nixos.org/manual/nixpkgs/stable/#topythonapplication-function)
