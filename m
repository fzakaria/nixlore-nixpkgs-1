From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: add {jre21, jre17, jre11}
Date: Wed, 09 Jul 2025 16:40:50 +0000
Message-ID: <422184.c3053318967@nixpkgs.nixlore.dev>
In-Reply-To: <422184@nixpkgs.nixlore.dev>
References: <422184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422184#issuecomment-3053318967
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @raboof 

> 'upstream' no longer publishes JRE's separate from JDK's: their recommendation is that if you don't know what you want, just use the JDK.
> 
> If you want to create a 'minimal' image, you can use jlink to take only those modules from the JDK that you need. I've made that easy for nixpkgs users by creating the `jre.nix` that takes the desired list of modules as a parameter in #98383

Yes i know that.
I'm simply offering a clean alternative.
You're free to refuse it.
PS : If the general opinion is not to add JRE, no problem.
You can close this PR.

Best Regards
