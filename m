From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2modman: update electron version
Date: Tue, 19 Dec 2023 20:36:58 +0000
Message-ID: <273455.c1863438833@nixpkgs.nixlore.dev>
In-Reply-To: <273455@nixpkgs.nixlore.dev>
References: <273455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273455#issuecomment-1863438833
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `meta.mainProgram` from `pname` is wrong, it shouldn't be a variable but a string literal.

Is there a reference in nixpkgs for this best practice? Personally, I have no argument for suggesting this when the derivation is written using `stdenv.mkDerivation rec`, since `meta.mainProgram` is then not overridable.
