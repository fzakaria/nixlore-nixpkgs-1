From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module does not autostart
Date: Mon, 23 Jun 2025 09:21:08 +0000
Message-ID: <339865.c2995639169@nixpkgs.nixlore.dev>
In-Reply-To: <339865@nixpkgs.nixlore.dev>
References: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865#issuecomment-2995639169
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this is a long standing issue with user units and NixOS. I can't find the issue that's tracking this right now
> 
> [@Scrumplex](https://github.com/Scrumplex) , was this it or was it somewhere else?
> 
>     * [systemd user-units can't be easily enabled/disabled per user #21460](https://github.com/NixOS/nixpkgs/issues/21460)

Not quite. I meant that changes to user units don't cause restarts to user services unless Home Manager (or a similar tool) is used.
