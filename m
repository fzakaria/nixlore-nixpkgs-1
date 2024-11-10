From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csharprepl: format, refactor meta, fix runtime environment, 0.6.6 -> 0.6.7
Date: Sun, 10 Nov 2024 07:26:59 +0000
Message-ID: <354549.rc1835609942@nixpkgs.nixlore.dev>
In-Reply-To: <354549.patch.8ba9801c3857@nixpkgs.nixlore.dev>
References: <354549@nixpkgs.nixlore.dev> <354549.patch.8ba9801c3857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354549#discussion_r1835609942
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csharprepl/package.nix b/pkgs/by-name/cs/csharprepl/package.nix
> @@ -10,7 +10,7 @@ buildDotnetGlobalTool {
>    version = "0.6.6";
>  
>    dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  dotnet-runtime = dotnetCorePackages.sdk_8_0;

Perhaps leave a comment here on why it requires the whole SDK
