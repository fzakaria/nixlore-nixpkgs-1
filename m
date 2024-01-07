From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wxpython: rename from wxPython_4_2
Date: Sun, 07 Jan 2024 16:58:04 +0000
Message-ID: <279359.rc1444039371@nixpkgs.nixlore.dev>
In-Reply-To: <279359.patch.7bc5606a9f5d@nixpkgs.nixlore.dev>
References: <279359@nixpkgs.nixlore.dev> <279359.patch.7bc5606a9f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279359#discussion_r1444039371
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -485,8 +485,9 @@ mapAliases ({
>    webapp2 = throw "webapp2 is unmaintained since 2012"; # added 2022-05-29
>    websocket_client = websocket-client; # added 2021-06-15
>    word2vec = throw "word2vec has been removed because it is abandoned"; # added 2023-05-22
> -  wxPython_4_0 = throw "wxPython_4_0 has been removed, use wxPython_4_2 instead"; # added 2023-03-19
> -  wxPython_4_1 = throw "wxPython_4_1 has been removed, use wxPython_4_2 instead"; # added 2023-03-19
> +  wxPython_4_0 = throw "wxPython_4_0 has been removed, use wxpython instead"; # added 2023-03-19
> +  wxPython_4_1 = throw "wxPython_4_1 has been removed, use wxpython instead"; # added 2023-03-19

Should there be an alias for `wxPython_4_2` as well?
