From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: phpExtensions.opentelemetry 1.0.2 on MacOS Sonoma
Date: Thu, 18 Apr 2024 07:08:15 +0000
Message-ID: <304809.c2063171344@nixpkgs.nixlore.dev>
In-Reply-To: <304809@nixpkgs.nixlore.dev>
References: <304809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304809#issuecomment-2063171344
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I believe this issue should be reported on the original repository. Maybe we should also make sure the compilation is done with gcc instead of clang, as I don't see any reference to clang in the original repository.
