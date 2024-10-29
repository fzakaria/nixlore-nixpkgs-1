From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade-assistant: init at 0.5.820
Date: Tue, 29 Oct 2024 04:36:06 +0000
Message-ID: <352011.rc1820074024@nixpkgs.nixlore.dev>
In-Reply-To: <352011.patch.17cb1c22c66f@nixpkgs.nixlore.dev>
References: <352011@nixpkgs.nixlore.dev> <352011.patch.17cb1c22c66f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352011#discussion_r1820074024
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upgrade-assistant/package.nix b/pkgs/by-name/up/upgrade-assistant/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +  pname = "upgrade-assistant";
> +  version = "0.5.820";
> +
> +  nugetHash = "sha256-GB+q5aZRkBTeXUbIPjkPsll6pSI/H6Iyh5mY53uT284=";
> +
> +  meta = {
> +    homepage = "https://github.com/dotnet/upgrade-assistant";
> +    description = "A tool to assist developers in upgrading .NET Framework applications to .NET 6 and beyond";

```suggestion
    description = "Tool to assist developers in upgrading .NET Framework applications to .NET 6 and beyond";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
