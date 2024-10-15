From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 15 Oct 2024 22:43:08 +0000
Message-ID: <348821.c2415294573@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821#issuecomment-2415294573
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you find an answer to how to do channels nicely I could be interested.
> 
> For msedge I'm currently looking at following google-chrome and not packaging the beta channels. (#347836)
> 
> Does the version of this need to exactly match edge? Should we tie this to the edge update script?

I think the driver needs to be >= edge to work and only works within the same channel, have to read up on that tho
