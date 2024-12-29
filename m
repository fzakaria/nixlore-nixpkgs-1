From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] bottles: 51.13 -> 51.15
Date: Sun, 29 Dec 2024 18:20:16 +0000
Message-ID: <366437.c2564804744@nixpkgs.nixlore.dev>
In-Reply-To: <366437@nixpkgs.nixlore.dev>
References: <366437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366437#issuecomment-2564804744
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `bottles 51.17` is out and already in `unstable`, could you backport it instead?
> 
> Hi, I am sorry but i seriously don't know how to backport it, I was facing a some issues with some of the dependencies in bottles and thought it might be issue with the version (Which i just went back to using flatpak), But i don't know how to exactly backport it which is the reason i directly pushed it in 24.11 branch

What you are doing here **is** backporting. Unstable is currently on 51.17, so the question was whether you could bump it to 51.17 here, too, instead of just 51.15.
