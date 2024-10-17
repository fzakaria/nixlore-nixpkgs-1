From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton*: 3.0.0 -> 3.1.0
Date: Thu, 17 Oct 2024 07:53:50 +0000
Message-ID: <349159.c2418821856@nixpkgs.nixlore.dev>
In-Reply-To: <349159@nixpkgs.nixlore.dev>
References: <349159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349159#issuecomment-2418821856
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it sarcastic or was this test really already broken ?
> 
> An understandable confusion! Yes it was broken, which I just took as a given since we've never run the pytest suite before ("pytorch is our test"):
> 
> > ... [#328247 (comment)](https://github.com/NixOS/nixpkgs/pull/328247#issuecomment-2411955895)
> > I currently observe about 20 tests failing and spitting out junk: https://gist.github.com/SomeoneSerge/f9bd9ececc3a16438bd087edadf0fef4
> 
> The "OutOfResource" parts can be probably put in disabledTests, but iirc a few tests spat out outright gibberish

The "OutOfResource" Tests work for me, I guess you need more resources. If I build it on 64C/128T CPU with a GPU piped into the nix builder it works.
