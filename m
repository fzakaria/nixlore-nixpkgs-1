From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [24.05 backport] nodejs changes
Date: Sun, 01 Sep 2024 14:16:22 +0000
Message-ID: <336570.c2323359416@nixpkgs.nixlore.dev>
In-Reply-To: <336570@nixpkgs.nixlore.dev>
References: <336570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336570#issuecomment-2323359416
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I'm not against backporting it ever, but I'd rather not be the one doing it.

I don't think this needs to be backported at all: yes, further version bumps and all of that will be more painful, but I'd argue it's less of a risk than backporting all the build-system changes. Also, the situation will resolve itself by the end of the year when 24.05 gets retired.

> Unless I'm missing something, that's currently the case

I thought this wasn't the case before since the build-system changes were included? But on a second glance, this isn't the case anymore (I guess the `NINJA` env change was a red herring and I fell for it :see_no_evil: ).

In that case it's fine I'd say.
