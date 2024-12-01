From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sun, 01 Dec 2024 20:07:23 +0000
Message-ID: <323382.c2510231548@nixpkgs.nixlore.dev>
In-Reply-To: <323382@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#issuecomment-2510231548
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for working on this! I just wanted to play around with `kcc` and saw it was in sore need of an update. Much appreciated!
> > I don't think anything in my review is a blocker, just some improvements.
> > It would be nice to add auto-update passthru sections for both packages and a passthru version test for `kcc`, which would look like this for `kcc`.
> > ```
> >   passthru = {
> >     tests.version = testers.testVersion {
> >       package = kcc;
> >     };
> >     updateScript = nix-update-script { };
> >   };
> > ```
> 
> Can you elaborate on this please? I am not sure to understand what it does.

I am correct, the last comment to address is the passthru.

```
 passthru = {
    tests.version = testers.testVersion {
      package = kcc;
    };
    updateScript = nix-update-script { };
  };
```

Although I did add the `updateScript` I did not succeed for the `tests.version`.
