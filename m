From: "tri-ler" <tri-ler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Update octoprint plugins
Date: Thu, 15 Aug 2024 01:54:32 +0000
Message-ID: <319931.c2290341475@nixpkgs.nixlore.dev>
In-Reply-To: <319931@nixpkgs.nixlore.dev>
References: <319931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319931#issuecomment-2290341475
X-GitHub-Login: tri-ler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey, thanks for taking a look. I think it makes more sense to me to keep the formatting the same across the plugins as well as keeping it the same as the plugin's official repo.
> 
> I completely understand your reasoning and motivation! However there still should be some changes to keep thinks consistent across `nixpkgs`:
> 
> * No period at the end of a description
> * _Short_ description. Please just one sentence
> * Not start with an article
> 
> It is fine if you reword upstreams description. It should reflect what the plugin does, but this not have to be a word-by-word copy of the description upstream. Also I'm fine if you do not want the keep the `longDescription` in `obico`
> 
> For reference, there are attempts to normalize these things across `nixpkgs` (eg #317959) and also these recommendations are mentioned here https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes so I'm inclined to "do it right" the first time.

Hey, 

Thanks for showing me this, I did not know. I definetly agree about the need to normalize things and doing it right the first time. I have updated the PR with the changes you suggested.
