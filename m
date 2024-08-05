From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Mon, 05 Aug 2024 23:09:25 +0000
Message-ID: <286496.c2270069547@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#issuecomment-2270069547
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edmundmiller note what I wrote to you earlier:
> 
> > You should squash the commits in such a way that every package gets a single `init` commit, and the order of commits is such that Nixpkgs is able to evaluate correctly after every commit.
> > Other then that, looks good to me.
> 
> That is not done nor here nor in #284361. Please note also the ofborg evaluation error.

@doronbehar Thanks, I appreciate your reviews! These are my first python packages I've contributed, so I'm trying to get familiar with all the infrastructure here.
