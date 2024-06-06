From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 13:11:34 +0000
Message-ID: <317646.c2152425899@nixpkgs.nixlore.dev>
In-Reply-To: <317646@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#issuecomment-2152425899
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering master:
https://github.com/erlang/otp/blob/master/lib/os_mon/src/disksup.erl#L394

I suspect `erlang/28.nix` will need same patch. I think would be best to assume all forward versions will need this patch.

And then, making it conditional for previous versions at `generic.nix` might be best.
