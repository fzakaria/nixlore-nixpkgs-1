From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: 3.2.0 -> 4.0.0
Date: Tue, 05 Dec 2023 19:26:34 +0000
Message-ID: <272315.rc1416180482@nixpkgs.nixlore.dev>
In-Reply-To: <272315.patch.a9a2e3a4ad80@nixpkgs.nixlore.dev>
References: <272315@nixpkgs.nixlore.dev> <272315.patch.a9a2e3a4ad80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272315#discussion_r1416180482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/common.nix b/pkgs/servers/mobilizon/common.nix
> @@ -1,26 +1,19 @@
>  { fetchFromGitLab, applyPatches, fetchpatch }: rec {

```suggestion
{ fetchFromGitLab, applyPatches }: rec {
```
