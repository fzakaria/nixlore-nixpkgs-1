From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Migrate rev -> tag batch 1
Date: Thu, 19 Jun 2025 19:26:28 +0000
Message-ID: <418147.c2988971881@nixpkgs.nixlore.dev>
In-Reply-To: <418147@nixpkgs.nixlore.dev>
References: <418147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418147#issuecomment-2988971881
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please make your point? I still don't get it.
> 
> 
> 
> Why would you prefer:
> 
> 
> 
> ```nix
> 
> rev = version;
> 
> ```
> 
> 
> 
> over
> 
> 
> 
> ```nix
> 
> tag = version;
> 
> ```
> 
> 
> 
> ?

I checked the changes again. All of them have sha-256 hash, so I guess I am okay! thank you for bearing with me! 😄
