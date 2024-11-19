From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.nvim-compe: deprecate for nvim-cmp
Date: Tue, 19 Nov 2024 21:30:56 +0000
Message-ID: <357347.rc1849081279@nixpkgs.nixlore.dev>
In-Reply-To: <357347.rc1849077941@nixpkgs.nixlore.dev>
References: <357347@nixpkgs.nixlore.dev> <357347.rc1849077941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357347#discussion_r1849081279
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
> @@ -43,6 +59,10 @@
>          "date": "2021-08-22",
>          "new": "bufferline-nvim"
>      },
> +    "nvim-compe": {
> +        "date": "2022-01-27",

Yeah, that might be true.. I thought it was when they were deprecated/archived. But, it looks like it's being used for the throw message. I saw recent additions though that didn't use the date of adding it and used a different date.
