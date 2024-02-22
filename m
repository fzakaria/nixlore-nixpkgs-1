From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Thu, 22 Feb 2024 23:55:14 +0000
Message-ID: <288149.c1960530946@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#issuecomment-1960530946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a hill I'm willing to die on but my vote goes towards keeping legacy version for now just so we can keep turbogit and putting warning in place. We can follow with hard removal after (even short) period of time.

We cannot add a warning since ofborg will complain. I also do not have a real motivation to keep libgit2 overrides just for one package, especially since the package is basically dead and the maintainer is not taking care of it for roundabout a year now.

@yusdacra you want to update turbogit to support a newer libgit2 version?
