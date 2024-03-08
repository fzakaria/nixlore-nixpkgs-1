From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 08 Mar 2024 22:03:50 +0000
Message-ID: <293838.c1986484778@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-1986484778
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a decision from the upstream maintainers to not provide an easy link to their CVS repos.
Ask them for an easier-to-find link.

same logic can be applied to say that `meta.downloadPage` and `meta.changelog` shouldn't exist.

project homepages are usually designed for users, not developers, in my experience they rarely put the git repo front and center.

> Indeed there are many times we find the opposite: the software has only the repository as its homepage.
E.g. I keep bqn-mode in github and never set a dedicated homepage for it.

if you mean packages that don't have a dedicated homepage, and use the git forge instead: yes, i am well aware of that.  i mention it in the original post.

if you mean packages that have a dedicated homepage, and use this git forge despite this: as far as i can tell this is incorrect metadata.  the homepage should point to the homepage, doing otherwise is just confusing.
