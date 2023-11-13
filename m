From: "elijahimmer" <elijahimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a `meta.instructions` field
Date: Mon, 13 Nov 2023 20:24:02 +0000
Message-ID: <267284.c1809013821@nixpkgs.nixlore.dev>
In-Reply-To: <267284@nixpkgs.nixlore.dev>
References: <267284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267284#issuecomment-1809013821
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that a fair number of use cases for this should just be other options in the module to enable it instead of telling them to go and do something else, that just feels against the ideas of making it declarative.
Yet this cannot/should not be done for some things, but I think putting instructions in it wouldn't be the best idea.
There could be a tips field or something like that that just gives some small information, but I don't think it is a good idea to basically maintain a wiki in the modules themselves. 
(to me even the tips field feels like it should just be a comment in the enabled field)
