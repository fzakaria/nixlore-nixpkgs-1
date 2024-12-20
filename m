From: "mjrusso" <mjrusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_18: init at 1.18.0
Date: Fri, 20 Dec 2024 14:51:34 +0000
Message-ID: <366645.c2557158564@nixpkgs.nixlore.dev>
In-Reply-To: <366645@nixpkgs.nixlore.dev>
References: <366645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366645#issuecomment-2557158564
X-GitHub-Login: mjrusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if there was ever a full plan to describe when we should be bumping the default OTP or Elixir versions. I have been somewhat away from nixpkgs for a little while.
> 
> I think OTP 27 has been around long enough that it is worth bumping. Though, we may want to bump to 26 for a while, then to 27. I can see about putting up a PR to bump the default OTP version a little later today, or if someone else wants to do it sooner, please do and link to this ticket so everyone has an easy time finding it.
> 
> As for Elixir, it is probably worth having a discussion with the current beam maintainers in order to figure this type of thing out. I will see about a way to discuss this with as many people in the beam maintainers list as I can to see if we can come up with some kind of agreement we can follow going forward.

My apologies if this debate has already been hashed out, but is there any reason why the policy can't be to bump to the latest stable Erlang/OTP release with each Elixir package update? This release, for example, has features that use new functionality added to Erlang/OTP 27.
