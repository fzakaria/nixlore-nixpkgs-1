From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sun, 03 Mar 2024 18:15:19 +0000
Message-ID: <287565.c1975250217@nixpkgs.nixlore.dev>
In-Reply-To: <287565@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#issuecomment-1975250217
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! I've tested the NixOS module as well now. 
> 
> A noticed this in the logs:
> ```
> ⚠ "next start" does not work with "output: standalone" configuration. Use "node .next/standalone/server.js" instead.
> ```
> 
> I don't really have the next.js knowhow to know if this is a big deal or not. But everything seems to be working nicely, so it's probably fine. Just mentioning.
> 
> And lastly, with the default Nginx config you can easily get `413 Request Entity Too Large` when uploading a larger file. This can be fixed by setting `client_max_body_size` in the nginx location block for `/api`. Do you think it's worth setting this by default and exposing it as a config option?

I mentionned it in the doc I wrote so I don't think that create a wrapper around this nginx option is a good idea as it can easily cause unclear conflicts
