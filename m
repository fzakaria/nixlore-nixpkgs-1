From: "nktrjsk" <nktrjsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf with nativeMessagingHosts
Date: Tue, 03 Jun 2025 12:30:58 +0000
Message-ID: <374882.c2935015060@nixpkgs.nixlore.dev>
In-Reply-To: <374882@nixpkgs.nixlore.dev>
References: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882#issuecomment-2935015060
X-GitHub-Login: nktrjsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `hasMozSystemDirPatch = true` solves this issue for me.
> 
> package = pkgs.librewolf.override {
>   nativeMessagingHosts = with pkgs; [
>      ...
>   ];
>   hasMozSystemDirPatch = true;
> };

Thank you for sharing this fix 👍🙏
