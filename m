From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Wed, 06 Mar 2024 01:08:47 +0000
Message-ID: <289799.c1979900141@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1979900141
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know you'd rather just get this merged, but I was wondering how I can test this package? I'm not very familiar with .NET, but the package built fine on my mac, and looking at the package it seems the platforms should rather be

```
    platforms = platforms.unix ++ platforms.windows;
```

I tried to just run it, but that didn't seem to work:

```
$ result/bin/dotnet-gitversion
zsh: killed     result/bin/dotnet-gitversion
```
