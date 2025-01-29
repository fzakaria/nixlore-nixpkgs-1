From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 14:37:04 +0000
Message-ID: <377743.c2621833588@nixpkgs.nixlore.dev>
In-Reply-To: <377743@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#issuecomment-2621833588
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Here are some exports for the `most popular` but, you will notice actual core dependency plugins missing since they don't get starred.
> 
> That's the downside of the automated approach... Although, we could combine both.
> 
> Also, instead of doing (n_stars > threshold), we could select the top n plugins.

Yeah, it'd need to be a combined. `mostPopular ++ coreDependencies`
