From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 14:06:37 +0000
Message-ID: <326785.c2227361676@nixpkgs.nixlore.dev>
In-Reply-To: <326785@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#issuecomment-2227361676
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A member of the NuGet team [points out](https://github.com/NuGet/NuGetGallery/issues/10026#issuecomment-2227359689):

> For packages that have an existing `.signature.p7s` file, this would not work [to recover the original package]. This most often occurs when the package is author signed. In this case the `.signature.p7s` file is modified to contain a repository counter signature.

I'm pretty sure we don't care about that: we don't care about recovering the *original* package so much as recovering a deterministic version of the package.
