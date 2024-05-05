From: "rodarima" <rodarima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dillo: 3.0.5-unstable-2021-02-09 -> 3.1.0
Date: Sun, 05 May 2024 11:06:43 +0000
Message-ID: <309188.c2094760834@nixpkgs.nixlore.dev>
In-Reply-To: <309188@nixpkgs.nixlore.dev>
References: <309188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309188#issuecomment-2094760834
X-GitHub-Login: rodarima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like I looked into this a few months ago and reached the same conclusion, here's a note from my wiki:
>
> > add/replace dillo forks
> >
> > * dillo → https://github.com/dillo-browser/dillo
> > * dillong → https://github.com/crossbowerbt/dillo-plus
>
> so go ahead with the dillong → dillo-plus pr.
>
> Unfortunately it seems like the dillo-browser fork [did not receive the original authors' blessing to use the same name](https://github.com/dillo-browser/dillo/issues/53), but original dillo is long dead so I feel like switching to this fork is ok.

AFAIK bkil has not contributed to the dillo project nor any fork of it. Please read the relase notes and changelog to see more details and see who contributed what: https://dillo-browser.github.io/latest.html

We keep trying to contact Jorge and [other core developers](https://dillo-browser.github.io/old/D_authors.html).

Some of them are aware, here is Johannes reply:

> Date: Sat, 30 Dec 2023 10:31:12 +0100 (GMT+01:00)
> From: Johannes Hofmann
> To: Rodrigo Arias Mallo
> Cc: Jorge Arellano Cid, Andreas Kemnade, Sebastian Geerken, corvid, Luca Rota
> Subject: Re: Resurrecting Dillo
>
> Hi Rodrigo,
>
> I didn't hear from Jorge for quite some time. I'm happy to help you to get the
> latest sources but it may take some time.
>
> Best Regards,
> Johannes
>
> 30.12.2023 03:44:13 Rodrigo Arias Mallo <r...@gmail.com>:
>
> > Hi,
> >
> > I don't want Dillo to die, so I'm trying to resurrect it here:
> >
> > https://github.com/dillo-browser/dillo
> >
> > Since the dead of dillo.org I cannot longer contact any of the
> > developers via email or the mailing list. Is any of you still in contact
> > with Jorge or other core developers or can provide a way to reach them?
> >
> > Also, reading the mercurial logs I see references to a test suite like
> > "http://www.dillo.org/test/4648/test-suite.v1.txt" which would be nice
> > to recover, if you still have access to the server.
> >
> > I'm guessing Dillo would reach 25 years soon, so it would be nice to
> > celebrate :-)
> >
> > Best regards,
> > Rodrigo.

Regarding the PR, thanks for updating it so quickly! You can also link Dillo with LibreSSL in case you want to add it to the TODO line.
