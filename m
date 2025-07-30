From: "aabizri" <aabizri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create any project in UnityHub
Date: Wed, 30 Jul 2025 10:20:11 +0000
Message-ID: <419634.c3135694811@nixpkgs.nixlore.dev>
In-Reply-To: <419634@nixpkgs.nixlore.dev>
References: <419634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419634#issuecomment-3135694811
X-GitHub-Login: aabizri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dreamail 

> > Then, I run my editor of choice like this:
> > ```
> > LD_LIBRARY_PATH=/usr/lib unityhub-fhs-env ~/Unity/Hub/Editor/6000.1.9f1/Editor/Unity -projectpath .
> > ```
> 
> hub can not be login if I pass LD_LIBRARY_PATH=/usr/lib to it. Is there any solution to work with it?

I have a similar issue (somehow the login on the browser doesn't activate the hub), so I'm not actually using the hub for anything other than the fhs and installing editor versions.
To login, I do so via the editor command line.
