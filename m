From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Sun, 08 Mar 2026 14:45:27 +0000
Message-ID: <301782.c4019182439@nixpkgs.nixlore.dev>
In-Reply-To: <301782@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#issuecomment-4019182439
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > If I understand correctly, this pull request has not been processed for over a year. I will therefore close it.
> > > 
> > > 
> > > kicost seems like a useful thing, I'd like to see it in nixpkgs.
> > 
> > 
> > Yes, me too. Then he'd better get his act together after more than a year, or I'll take over. This can't be true.
> 
> Get my act together ? The PR was ready to merge for months without any reviewers.
> 
> I won't spend any more time on this, I don't appreciate the hostility in that last comment. Feel free to take over.

You can't merge it like that. You'll definitely have to go back and do it again. Seriously, though. You can't leave a PR lying around for over a year and then expect it to work. For starters, kicost now has to deal with `kicost-digikey-api-v4` in addition to `kicost-digikey-api-v3`. Or that your package declarations don't comply with the standard. You don't declare Python packages with `dependencies = with python3Packages;`. The individual names of the dependencies have to be written at the top of the nix function. Your Pr is not mergable like that.
