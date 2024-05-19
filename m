From: "JZL" <JZL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2text: 1.3.2a -> 2.2.3
Date: Sun, 19 May 2024 17:42:12 +0000
Message-ID: <312788.c2119310672@nixpkgs.nixlore.dev>
In-Reply-To: <312788@nixpkgs.nixlore.dev>
References: <312788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312788#issuecomment-2119310672
X-GitHub-Login: JZL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok yeah, looks like it's still failing on darwin [here](https://logs.ofborg.org/?attempt_id=60e7fd64-8c1d-4eb6-a3bd-587bbc162c5b&key=nixos%2Fnixpkgs.312788)
> ./iconvstream.h:21:10: fatal error: 'iconv.h' file not found

I can try to see how to add it as a build dependency but don't want you to have to keep testing my attempts. I don't have access to a nix-enabled mac, maybe I can hack together with github runners just to try, and then borg will do the final test and hopefully recapitulate. I can't find documentation of other people because borg is so nice
