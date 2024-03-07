From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_9: init at 9.0.0-preview.1
Date: Thu, 07 Mar 2024 16:10:24 +0000
Message-ID: <290636.c1983867461@nixpkgs.nixlore.dev>
In-Reply-To: <290636@nixpkgs.nixlore.dev>
References: <290636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290636#issuecomment-1983867461
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I couldn't reproduce it.  Could also be something in $HOME (e.g. ~/.nuget)?

P.S. The test I added I uses the `web` instead of `webapi` template, because the latter has some dependencies on non-sdk stuff:
```
    <PackageReference Include="Microsoft.AspNetCore.OpenApi" Version="9.0.0-preview.1.24081.5" />
    <PackageReference Include="Swashbuckle.AspNetCore" Version="6.4.0" />
```
