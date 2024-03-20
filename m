From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.56.0 -> 2.58.0
Date: Wed, 20 Mar 2024 17:48:12 +0000
Message-ID: <297495.c2010237960@nixpkgs.nixlore.dev>
In-Reply-To: <297495@nixpkgs.nixlore.dev>
References: <297495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297495#issuecomment-2010237960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not sure if there was a better way to do this. Let me know if I missed a tool or something, I'm always keen to learn!

Unfortunately, upstream doesn't make this super easy to translate for Nix. Alternative would be to move it out of nixpkgs into NUR, using something like poetry2nix which would be less of a maintenance burden, but less useful for mainstream consumption.
