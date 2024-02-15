From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Thu, 15 Feb 2024 01:09:04 +0000
Message-ID: <286368.c1945203951@nixpkgs.nixlore.dev>
In-Reply-To: <286368@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#issuecomment-1945203951
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to split of `svg-flatten` into a separate package? If so consider moving its definition to a separate folder in `by-name` and `inherit (gerbolyze) version src;`

I don't think `svg-flatten` should be a separate package. It seems a handful of projects exist with this name, and Gerbolyze seems to be the only one that uses this piece of code. I had initially split it off, but decided to do it this way after some consideration.
