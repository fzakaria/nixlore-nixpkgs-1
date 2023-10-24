From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rambox is crashing on start
Date: Tue, 24 Oct 2023 15:59:01 +0000
Message-ID: <261988.c1777546731@nixpkgs.nixlore.dev>
In-Reply-To: <261988@nixpkgs.nixlore.dev>
References: <261988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261988#issuecomment-1777546731
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I just found a workaround. I added this line to the `wrapType2` call:
> 
> ```
> extraPkgs = pkgs: with pkgs; [ procps ];
> ```

@jceb, sorry I am not sure if I 100% follow what you did? Where did you add this? Could you elaborate, please?
