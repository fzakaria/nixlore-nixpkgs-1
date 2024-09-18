From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Come up with a more appropriate flag name for the confusing `--use-remote-sudo`
Date: Wed, 18 Sep 2024 16:45:59 +0000
Message-ID: <342657.c2358958412@nixpkgs.nixlore.dev>
In-Reply-To: <342657@nixpkgs.nixlore.dev>
References: <342657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342657#issuecomment-2358958412
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You don't have to.

That was just an FYI.

> the dialog

Ohh, yeaah, I know the dialog. I always lowkey wondered how does this work from the code standpoint.

> > 3. At what point exactly will the password prompt appear in the case of (1)?
> 
> It should use systemd+polkit authentication in all cases, so when the user isn't root the prompt will just appear,.and when it is, everything works as before. We would do the same trick for remote deployment, as we are doing for remote sudo now.

"The prompt will just appear" does not answer the question. When during the execution time of `nixos-rebuild switch` will it show up? Same as with the flag included, i.e., right before switching the profile?
> As noted, no more flags are needed.

I guess that's true, since the prompt will show up without the flag or the sudo. So does this mean that the confusing flag name lives on?
