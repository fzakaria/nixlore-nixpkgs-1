From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: check FQDN for flake attribute
Date: Wed, 21 Aug 2024 16:27:59 +0000
Message-ID: <315234.c2302501693@nixpkgs.nixlore.dev>
In-Reply-To: <315234@nixpkgs.nixlore.dev>
References: <315234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315234#issuecomment-2302501693
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, I would prefer to have this change, but if I understand it correctly, this breaks the current behavior of defaulting to the hostname, i.e. this change may break current configurations & user habits, which might be undesireable.

I haven’t looked into it much, so I am just asking for now, but is there an easy way to make it so that it uses the fqdn if the flake contains such host configuration & then to possibly fallback to the hostname? I think this should break way less configurations & user habits.
