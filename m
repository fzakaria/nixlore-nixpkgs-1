From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Wed, 23 Oct 2024 22:57:20 +0000
Message-ID: <349555.c2433687282@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2433687282
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built up to `hello` and @reckenrode and @niklaskorz are testing the .NET build and Rust bindgen stuff. Ran into an issue with Swift; had to undo an equivalent obsolete patch there. Will confirm that fixed it tomorrow (though Swift doesn’t even build on Hydra right now).
