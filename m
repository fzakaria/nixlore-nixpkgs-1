From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: 'lisp-modules' in the nixpkgs
Date: Tue, 27 Aug 2024 10:52:45 +0000
Message-ID: <334006.c2312194612@nixpkgs.nixlore.dev>
In-Reply-To: <334006@nixpkgs.nixlore.dev>
References: <334006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334006#issuecomment-2312194612
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reported error is outside but due to the use of deprecated-before now-dropped old lisp module system, you probably have something using lispPackages or lispPackagesFor or lispPackagesNg in your config, and to translate it to `clisp.withPackages` (most probable replacement) there is a need to see what is being translated.
