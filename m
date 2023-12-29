From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove GTK2 from a typical plasma installation
Date: Fri, 29 Dec 2023 03:23:59 +0000
Message-ID: <270266.c1871700542@nixpkgs.nixlore.dev>
In-Reply-To: <270266@nixpkgs.nixlore.dev>
References: <270266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1871700542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big ooofff, in what kind of minetrap did I walk here again?!

Thanks for bringing this up!

I think I am going to add a commit or two to #277221 which first of all change pinentry-* to not choose the output but only build the variant which was selected. Otherwise a platform couldn't build pinentry-qt if the gnome packages where broken which I think is kinda silly.

I also improve the module a bit over there to be IMO more expected and inline with how we would build things now and generally making it less breaking for future changes. Please take a look over there which should fix all remaining issues.
