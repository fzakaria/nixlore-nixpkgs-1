From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Tue, 07 Nov 2023 09:50:02 +0000
Message-ID: <265556.r1717207061@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#pullrequestreview-1717207061
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's great work @adamcstephens ! I love the tests that you have added :+1: 

> I know this rolls back some of the changes on the 8.3 upgrade

I went with vendor dependencies because it seemed easier to me (and was). The work you did is what I first attempted to do but I was quickly overwhelmed with issues and gave up. 

> I think this puts us in a better place to support different Perl versions than upstream

agree

I have no strong opinion on this. If this works this is all good to me. I just have a small reservation that we might run into issues not encountered upstream. But that's OK. We'll see how it goes.

Thx

Reviewed-by: jecaro <jecaro@users.noreply.github.com>
