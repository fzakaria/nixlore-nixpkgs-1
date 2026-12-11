From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 15:22:23 +0000
Message-ID: <582335.rc4889759595@nixpkgs.nixlore.dev>
In-Reply-To: <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4889759595
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152223.QBI7sV4aRNfXHsmxt-yz5oXPQjwldpoGMl2XjVXZ4uI@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -34,6 +41,10 @@
>  }:
>  
>  let
> +  withBrowser = enableBrowser && browser != null;

```suggestion
  withBrowser = browser != null;
```
