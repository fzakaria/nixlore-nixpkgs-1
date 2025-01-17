From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bat: error: failed to run custom build command for `bat v0.25.0`
Date: Fri, 17 Jan 2025 16:35:35 +0000
Message-ID: <374500.c2598744489@nixpkgs.nixlore.dev>
In-Reply-To: <374500@nixpkgs.nixlore.dev>
References: <374500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374500#issuecomment-2598744489
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it appears this issue occurs in the derivation for `cargo-expand` (which uses bat), not `bat` itself.
