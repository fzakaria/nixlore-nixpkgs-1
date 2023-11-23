From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_19: init at 2.19.1, nixVersions.unstable: 2.18 -> 2.19
Date: Thu, 23 Nov 2023 15:08:47 +0000
Message-ID: <269439.rc1403504155@nixpkgs.nixlore.dev>
In-Reply-To: <269439.patch.5da3da619097@nixpkgs.nixlore.dev>
References: <269439@nixpkgs.nixlore.dev> <269439.patch.5da3da619097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269439#discussion_r1403504155
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -235,7 +239,7 @@ in lib.makeExtensible (self: ({
>  
>    stable = addFallbackPathsCheck self.nix_2_18;

```suggestion
  stable = addFallbackPathsCheck self.nix_2_19;
```
