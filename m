From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: 2.11.26 -> 2.11.30
Date: Wed, 05 Feb 2025 13:33:08 +0000
Message-ID: <379601.c2636867547@nixpkgs.nixlore.dev>
In-Reply-To: <379601@nixpkgs.nixlore.dev>
References: <379601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379601#issuecomment-2636867547
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterthebuddha Regarding the hash, you can just temporarily set it to the empty string (or `lib.fakeHash`), run the build and it will complain about a hash mismatch, telling you the actual hash which you can just copy paste
