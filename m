From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dstat: drop
Date: Tue, 21 Jan 2025 19:57:41 +0000
Message-ID: <375615.rc1924293565@nixpkgs.nixlore.dev>
In-Reply-To: <375615.patch.d5350856f32a@nixpkgs.nixlore.dev>
References: <375615@nixpkgs.nixlore.dev> <375615.patch.d5350856f32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375615#discussion_r1924293565
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -315,6 +315,7 @@ mapAliases {
>    dotnet-sdk_2 = throw "'dotnet-sdk_2' has been renamed to/replaced by 'dotnetCorePackages.sdk_2_1'"; # Converted to throw 2024-10-17
>    dotnet-sdk_3 = throw "'dotnet-sdk_3' has been renamed to/replaced by 'dotnetCorePackages.sdk_3_1'"; # Converted to throw 2024-10-17
>    dotnet-sdk_5 = throw "'dotnet-sdk_5' has been renamed to/replaced by 'dotnetCorePackages.sdk_5_0'"; # Converted to throw 2024-10-17
> +  dstat = throw "'dstat' has been removed because it has been unmaintained since 2020. Use dool instead."; # Added 2025-01-21

```suggestion
  dstat = throw "'dstat' has been removed because it has been unmaintained since 2020. Use 'dool' instead."; # Added 2025-01-21
```
