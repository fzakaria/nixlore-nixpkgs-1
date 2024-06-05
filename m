From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Wed, 05 Jun 2024 10:16:16 +0000
Message-ID: <313995.c2149425141@nixpkgs.nixlore.dev>
In-Reply-To: <313995@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#issuecomment-2149425141
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A final nit would be the ordering of the top attrset:
> I'd really recommend putting the python dependencies next to each other and putting lib above everything.

I have just sorted the dependencies.
The way you do it sounds good to me at first. I'm still new to the nix environment and would be grateful for any feedback.

I've learned a lot from your review, thank you very much!


> The package itself LGTM

What happens now with the MR? Can you merge it directly? Is there anything else I need to do?
