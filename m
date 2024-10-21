From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: 0.99.0 -> 0.99.1
Date: Mon, 21 Oct 2024 02:41:23 +0000
Message-ID: <350114.rc1808032922@nixpkgs.nixlore.dev>
In-Reply-To: <350114.patch.9455dd1c9d04@nixpkgs.nixlore.dev>
References: <350114@nixpkgs.nixlore.dev> <350114.patch.9455dd1c9d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350114#discussion_r1808032922
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -32,10 +32,10 @@ rustPlatform.buildRustPackage {
>      owner = "nushell";
>      repo = "nushell";
>      rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
