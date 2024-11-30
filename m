From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] runInLinuxVM: refactor structuredAttrs support, fix disko
Date: Sat, 30 Nov 2024 16:19:49 +0000
Message-ID: <360413.c2509022793@nixpkgs.nixlore.dev>
In-Reply-To: <360413@nixpkgs.nixlore.dev>
References: <360413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360413#issuecomment-2509022793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe that line could just be wrapped with an `if [ -v stdenv ]`?

I'd rather not do that, because this would silently hide other problems. We should find out why $stdenv is not set here.
