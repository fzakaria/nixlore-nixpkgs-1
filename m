From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 15 Jan 2025 08:10:01 +0000
Message-ID: <371449.c2591892687@nixpkgs.nixlore.dev>
In-Reply-To: <371449@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#issuecomment-2591892687
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I could add it as an optional dependency on darwin builds but I don't have a machine to test for other failures
> 
> Give it a try, I can test it for you. If it still doesn't work, we can add:
> 
> ```nix
>   badPlatforms = [
>     lib.systems.inspect.patterns.isDarwin
>   ];
> ```
Just pushed an update, let me know if it works then I clean up my commit tree
