From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-fzf-tab fails at startup
Date: Tue, 07 Nov 2023 12:16:33 +0000
Message-ID: <265955.c1798389042@nixpkgs.nixlore.dev>
In-Reply-To: <265955@nixpkgs.nixlore.dev>
References: <265955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265955#issuecomment-1798389042
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your points but at the same time I would really like to make running into such errors impossible. This hinders adoption in my opinion. Won't all of zsh native plugins have the same problem? Maybe we should only provide special handling for native plugins? Something like:
```
zsh.withNativePlugins(zsh-fzf-tab)
```

Sure then there would have to exist a special translation layer for each such native plugin as there is no standard how they are build. 


These are just my 2 cents, I understand the problem and can live with current implementation but I like when the design prevents invalid states.
