From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quictls: 3.1.5 -> 3.3.0
Date: Fri, 18 Oct 2024 17:40:44 +0000
Message-ID: <349325.c2422948119@nixpkgs.nixlore.dev>
In-Reply-To: <349325@nixpkgs.nixlore.dev>
References: <349325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349325#issuecomment-2422948119
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`finalAttrs` is a tool, which trades evaluation speed for propagating values correctly when overriding. A consensus on whether it is strictly preferred is yet to be established. In this case i don't see the need for `finalAttrs` for the sake of correctness.

> I thought it would be easier that way. 

A valid reason in my eyes
