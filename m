From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: add warning for startx
Date: Wed, 12 Jun 2024 14:27:30 +0000
Message-ID: <310880.c2163158662@nixpkgs.nixlore.dev>
In-Reply-To: <310880@nixpkgs.nixlore.dev>
References: <310880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310880#issuecomment-2163158662
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The issue is, I can see a lot of people don't do that.

I share this concern. I think ideally we would find some way we can make setup without DM more user friendly and remove the warning.

> Maybe the startx approach is for really advanced users anyway, and they should expect to have to figure out things like this on their own.

I see what you mean. But I think the promise of nixos should be to deal with these details in the abstraction. I think we should aim to setting users for success. The warning, as I see it, can actually even help people to get to the solution and it doesn't prevent them from finding it. So I personally feel warning might be appropriate unless we find a way to improve the situation.

>  I think detecting it at runtime is probably the only way that would work, not sure how to do that exactly.

I also don't have any idea but frankly I did not have proper time to look into this. But I have a feeling maybe @rnhmjoj might already have some informed opinion?
