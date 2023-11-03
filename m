From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdroidserver: 2.2.1 -> unstable-2023-10-23
Date: Fri, 03 Nov 2023 09:03:26 +0000
Message-ID: <265167.c1792079846@nixpkgs.nixlore.dev>
In-Reply-To: <265167@nixpkgs.nixlore.dev>
References: <265167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265167#issuecomment-1792079846
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not aware of the policy, I've seen it happen for packages that haven't been "released" in more than a year.
> 
> may I suggest, if there is a need to run version other than what is latest release, file an issue upstream about making a new release.

@linsui and I are both also involved in upstream and the problem is that upstream is basically moving to fast currently. Nevertheless it's definitely discussed to release more often. But for the time beeing I think unsing a unstable version is reasonable, as upstream introduced some breaking changes (e.g. changing the metadata formatting) which conflicts with users of the release versions
