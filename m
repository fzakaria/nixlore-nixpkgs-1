From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: don't prefer hashed mirrors by default
Date: Thu, 08 May 2025 20:27:44 +0000
Message-ID: <405149.c2864232928@nixpkgs.nixlore.dev>
In-Reply-To: <405149@nixpkgs.nixlore.dev>
References: <405149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405149#issuecomment-2864232928
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Objections to backporting? TBH I wouldn’t consider this a breaking change, as it’ll still fetch from t.n.o if it can’t reach the specified host (and if anything was relying on this behavior by putting a bogus/incorrect URL in, that’s a bug).
