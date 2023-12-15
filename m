From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cope` produces deprecated errors about Perl's `given` and `when` keywords
Date: Fri, 15 Dec 2023 03:23:21 +0000
Message-ID: <274352.c1857210679@nixpkgs.nixlore.dev>
In-Reply-To: <274352@nixpkgs.nixlore.dev>
References: <274352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274352#issuecomment-1857210679
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the original upstream for `cope` hasn't been updated in 9 years (https://github.com/lotrfan/cope), there 
is a fork that committed a fix for this issue in Aug 2023 ->  https://github.com/xvybihal/cope/commit/866b52abcfde34d3028c23fa96d821c1370d520c

Perhaps we should package the fork instead?
