From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Fri, 19 Sep 2025 15:01:23 +0000
Message-ID: <420035.c3312549068@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3312549068
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also
> 
> ```nix
>   projectFile = "src/PixiEditor.Desktop/PixiEditor.Desktop.csproj";
> ```
> 
> seems to be enough then!

@XBagon, The issue is that it that the `fetch-deps` script doesn't seem to be smart enough to discover dependencies of those platform-conditional packages and just omits them.  
Specifying a single project file like that might work for building, but not fetching dependencies.
