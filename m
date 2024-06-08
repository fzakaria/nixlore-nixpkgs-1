From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: use qt5
Date: Sat, 08 Jun 2024 17:00:54 +0000
Message-ID: <317321.c2156104288@nixpkgs.nixlore.dev>
In-Reply-To: <317321@nixpkgs.nixlore.dev>
References: <317321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317321#issuecomment-2156104288
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Except that the build failure on x86_64-darwin seems new, would you be able to fix it?

That’s not related to qt as far as I can tell: https://github.com/NixOS/nixpkgs/issues/314160

It might be as simple as overriding `stdenv` in the `callpackage` parameters to fix though, let me see.
