From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dotnet format
Date: Tue, 13 Feb 2024 23:49:39 +0000
Message-ID: <288680.c1942866274@nixpkgs.nixlore.dev>
In-Reply-To: <288680@nixpkgs.nixlore.dev>
References: <288680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288680#issuecomment-1942866274
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> you mean installing it via the dotnet tool packagemanager? that seems to produce mixed results because it requires having the sdks installed? I could only get it to work on one if my machines

I meant that `dotnet` itself comes with `dotnet-format`, you just need to run `dotnet format`. Or is there a difference between the two I did not notice?
