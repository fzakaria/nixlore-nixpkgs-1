From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 22 Mar 2024 02:31:28 +0000
Message-ID: <294347.c2014201079@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2014201079
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to pick some ideas tomorrow.
But I want to bring an idea that was said to me yesterday:

`meta.repository` is an attribute suitable for `src`s, especially those made from `fetchFrom.*`. 
The outer derivation can/should inherit it, instead of overloading `src.meta.homepage`.
