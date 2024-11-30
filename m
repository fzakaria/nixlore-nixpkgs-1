From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Sat, 30 Nov 2024 13:38:50 +0000
Message-ID: <355973.c2508965872@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2508965872
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like that is a contrived example, do you expect that to actually happen? This seems to be a theoretical concern to me, not a practical one.

I don't think it's contrived because of the number of similar issues I've seen with `name` / `pname` / `version`, all of which have this property where one of the attributes is the "full" one and the other one or two are the "specific" ones. It's sort of like a bug factory.

My preference here is pretty strong, but it _doesn't_ impact the interface of the function, just the implementation, so it's not blocking.
