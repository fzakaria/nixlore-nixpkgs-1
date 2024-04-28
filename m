From: "elijahimmer" <elijahimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: IronyModManager
Date: Sun, 28 Apr 2024 22:04:03 +0000
Message-ID: <284696.c2081671060@nixpkgs.nixlore.dev>
In-Reply-To: <284696@nixpkgs.nixlore.dev>
References: <284696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284696#issuecomment-2081671060
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm looking into potentially packaging this as well. But I'm not great at dotnet projects.

I forgot to post an update, but I have most of it working, the issue I have is that it has a private nuget dependency that they link in the repo, but doesn't exist in nuget. I have the file, but I could not get that dependency to work. I'll send more on it a little later when I have more time
