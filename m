From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: LWJGL fails to locate libGL.so
Date: Fri, 01 Dec 2023 17:48:59 +0000
Message-ID: <267463.c1836533160@nixpkgs.nixlore.dev>
In-Reply-To: <267463@nixpkgs.nixlore.dev>
References: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463#issuecomment-1836533160
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now I'm wondering whether there is a way to skip having to redetect java every now and then..
> 
> It sounds like an option or patch to autodetect on start would be useful as the default for prismlauncher in nixpkgs if this sort of issue will come up for everyone using it.

I thought about adding a feature to Prism to enforce a specific list of JREs. I just haven't gotten around to work on it.
