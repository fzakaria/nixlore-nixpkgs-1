From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Tue, 20 Aug 2024 11:13:02 +0000
Message-ID: <335989.rc1723135699@nixpkgs.nixlore.dev>
In-Reply-To: <335989.patch.fc086f122c34@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev> <335989.patch.fc086f122c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#discussion_r1723135699
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -921,6 +921,7 @@ mapAliases ({
>  
>    ma1sd = throw "ma1sd was dropped as it is unmaintained"; # Added 2024-07-10
>    MACS2 = macs2; # Added 2023-06-12
> +  mailctl = throw "mailctl has been supseseded upstream by oama"; # Added 2024-08-19

```suggestion
  mailctl = throw "mailctl has been superseeded upstream by oama"; # Added 2024-08-19
```
