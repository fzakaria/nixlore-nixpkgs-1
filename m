From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 00:53:42 +0000
Message-ID: <363439.c2529938640@nixpkgs.nixlore.dev>
In-Reply-To: <363439@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#issuecomment-2529938640
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It benefits me because I currently have all of this in my local config:
> 
> ```
>             permittedInsecurePackages = map (x: x.name) (with pkgs; [
>               dotnet-sdk_6
>               dotnet-sdk_6.unwrapped
>               dotnet-sdk_7
>               dotnet-sdk_7.unwrapped
>               dotnet-runtime_6
>               dotnet-runtime_6.unwrapped
>               dotnet-runtime_7
>               dotnet-runtime_7.unwrapped
>             ]) ++ [
>               "dotnet-core-combined"
>             ];
> ```
> 
> and I'm not going to realistically stop using those packages any time soon.
> 
> 

True, but is all of this worth it to avoid adding just one extra like per SDK?
This feels like too much work considering all the decision making and bikeshedding we're running into.
