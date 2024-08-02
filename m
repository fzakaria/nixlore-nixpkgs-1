From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix silently fails, making updating dotnet packages impossible
Date: Fri, 02 Aug 2024 13:45:00 +0000
Message-ID: <331648.c2265437673@nixpkgs.nixlore.dev>
In-Reply-To: <331648@nixpkgs.nixlore.dev>
References: <331648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331648#issuecomment-2265437673
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > see that it stops after saying Writing lockfile... (which is not the final thing it shoud output)
> 
> Do you mean `Succesfully wrote lockfile to ...`?

It stopped during the `nuget-to-nix` call, so it didn't reach the part where it printed `Succesfully wrote lockfile to ...`,
