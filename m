From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libc: break into many small derivations
Date: Tue, 26 Nov 2024 15:54:03 +0000
Message-ID: <359190.c2501230978@nixpkgs.nixlore.dev>
In-Reply-To: <359190@nixpkgs.nixlore.dev>
References: <359190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359190#issuecomment-2501230978
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very much like splitting it up! But can we do this without `-boot` though? Just adding some conditional stuff to those packages should work fine.
