From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 01 Aug 2024 16:05:41 +0000
Message-ID: <326272.c2263434171@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2263434171
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > * The second commit uses the `name` attribute to (imho) improve the names of the generated store paths slightly.
> > ```
> 
> […] I would advise against it. There is a PR from 2018 to generalize your idea (of including version attribute in the store name) (#49862) and even an RFC ([NixOS/rfcs#171](https://github.com/NixOS/rfcs/pull/171)) which has some pro and cons (e.g. [NixOS/rfcs#171 (comment)](https://github.com/NixOS/rfcs/pull/171#issuecomment-2082993487)) but genereally I would like to see the package namining scheme unchanged for this PR. […]

Ah, I didn't know this, sorry. Thanks for the quick response! I just added a commit that sticks again to the `pname` and `version` attributes instead of including the `version` manually in `name`. So together, the last two commits now simply remove some unnecessary parenthesis and add `"wrapper-lib"` into the name of the `wrapper-lib`'s `src` attribute.
