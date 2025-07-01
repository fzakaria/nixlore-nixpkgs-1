From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weidu: add mainProgram and cleanups
Date: Tue, 01 Jul 2025 10:03:53 +0000
Message-ID: <421419.c3023132110@nixpkgs.nixlore.dev>
In-Reply-To: <421419@nixpkgs.nixlore.dev>
References: <421419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421419#issuecomment-3023132110
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> cmakeFlags = [ “-Wno-dev” ]; # it vomits warnings that only upstream cares about
>> Are they not useful in Nix build logs?

If you happen to be working on the application, it makes a lot of sense but as a downstream consumer, it’s just noise.
