From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wofi: emojis not visible
Date: Mon, 28 Apr 2025 18:32:39 +0000
Message-ID: <401056.c2836135727@nixpkgs.nixlore.dev>
In-Reply-To: <401056@nixpkgs.nixlore.dev>
References: <401056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401056#issuecomment-2836135727
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect this could be a fonts configuration issue.
> 
> Could you apply these settings along with the enable default packages option? https://github.com/JohnRTitor/nix-conf/blob/cd74cccaa23222f813a0dd5729028267e0a0ea33/system/fonts.nix#L21-L28

Wow this fixed it
What attribute specifically solved it in your opinion?
I only configured fonts through stylix so the relevant option should propably be default behaviour on their end.
