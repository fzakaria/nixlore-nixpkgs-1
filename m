From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: smaller cuda plus minor simplifications
Date: Thu, 04 Jul 2024 20:25:33 +0000
Message-ID: <324659.rc1666046092@nixpkgs.nixlore.dev>
In-Reply-To: <324659.patch.ef732278c71d@nixpkgs.nixlore.dev>
References: <324659@nixpkgs.nixlore.dev> <324659.patch.ef732278c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324659#discussion_r1666046092
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix

@abysssol how'd you feel about inlining some of the let-in's as well? And maybe nixfmt-ing the expression?

If you prefer I can leave out the commit that moves the attributes around and you can handle this yourself
