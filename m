From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: 11.10.5 -> 11.11.2
Date: Thu, 28 Mar 2024 10:02:14 +0000
Message-ID: <299183.c2024821681@nixpkgs.nixlore.dev>
In-Reply-To: <299183@nixpkgs.nixlore.dev>
References: <299183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299183#issuecomment-2024821681
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes & no. 
The only part actually licensed under the CC-BY-NC-SA 4.0 is https://github.com/Floorp-Projects/Floorp-private-components, which - although pulled when fetching the sources due to being a git submodule - is [not built by default unless explicitly enabled](https://github.com/Floorp-Projects/Floorp-core/blob/2b3cb1081be1b2002919159f2658d39bfefb5f55/moz.configure).

So this does not build any of the new unfree parts - so I'd assume this does not constitute a package license change, as we do not distribute any of the CC-BY-NC-SA 4.0 licensed parts?
**But of course IANAL and happy to learn about if otherwise.**

I'm still pretty disconcerted about that change, to be quite honest. I even was the person that started the conversation upstream about this issue, as the repo mentioned above was completely private & inaccessible at first. At least that was solved, I guess.

As I also have pretty strong ethics regarding such matter, I think building without the unfree parts is the only _correct_ thing to do. I've committed to maintaining this package, yes, but then again I draw a strict line wrt. unfree software.
