From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Thu, 17 Oct 2024 15:09:04 +0000
Message-ID: <301666.c2419817459@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2419817459
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't build for me:
> ```
> Executing dotnetConfigureHook
>   Determining projects to restore...
> /build/source/UI/UI.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.win-x64 with version (= 8.0.10)
> /build/source/UI/UI.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.8 ]
>   Failed to restore /build/source/UI/UI.csproj (in 254 ms).
> ```

@corngood could you help with this? I'm not exactly sure how these AppHost things work...
