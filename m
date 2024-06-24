From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wallust: 2.10.0 -> 3.0.0-beta
Date: Mon, 24 Jun 2024 04:10:12 +0000
Message-ID: <318687.rc1650308584@nixpkgs.nixlore.dev>
In-Reply-To: <318687.patch.31453d6d04fd@nixpkgs.nixlore.dev>
References: <318687@nixpkgs.nixlore.dev> <318687.patch.31453d6d04fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318687#discussion_r1650308584
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallust/default.nix b/pkgs/applications/misc/wallust/default.nix
> @@ -6,7 +6,7 @@
>  , makeWrapper

```suggestion
, makeWrapper
, installShellFiles
```
