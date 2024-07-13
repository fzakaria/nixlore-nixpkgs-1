From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Sat, 13 Jul 2024 22:53:44 +0000
Message-ID: <326345.c2227124356@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2227124356
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here we go.  In case this proves useful for something:

```
  (fetchNuGet { pname = "Microsoft.Azure.WebJobs"; version = "3.0.39"; hash = "sha256-Ndym81F4BFIHsH4NF/weySuRdWgzQQM8hHsjTW8c1vs="; })
  (fetchNuGet { pname = "Microsoft.Azure.WebJobs"; version = "3.0.39"; hash = "sha256-DLFcCFeOQRMnZzPjJlQZEyVXX1iey/QTQKcT1br2q1I="; url = "https://azfunc.pkgs.visualstudio.com/e6a70c92-4128-439f-8012-382fe78d6396/_packaging/21e57804-e42a-44f4-a801-493faaf56251/nuget/v3/flat2/microsoft.azure.webjobs/3.0.39/microsoft.azure.webjobs.3.0.39.nupkg"; })
  (fetchNuGet { pname = "Microsoft.Azure.WebJobs.Core"; version = "3.0.39"; hash = "sha256-R8WFHImU5uctfCCF0cTzBlu+4QORk14Wku5tutxVzyI="; })
  (fetchNuGet { pname = "Microsoft.Azure.WebJobs.Core"; version = "3.0.39"; hash = "sha256-n1yL6u3IYK82N1zWCt9g5oqIRteX/tOI67z0FH8gR/k="; url = "https://azfunc.pkgs.visualstudio.com/e6a70c92-4128-439f-8012-382fe78d6396/_packaging/21e57804
  ```
