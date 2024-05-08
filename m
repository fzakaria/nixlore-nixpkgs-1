From: "bnlrnz" <bnlrnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-layout-ui: 1.4.7 -> 1.6.10
Date: Wed, 08 May 2024 11:34:09 +0000
Message-ID: <309789.c2100373165@nixpkgs.nixlore.dev>
In-Reply-To: <309789@nixpkgs.nixlore.dev>
References: <309789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309789#issuecomment-2100373165
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fails for me with
>
> ```
> results/wlr-layout-ui/bin/wlrlui
> Traceback (most recent call last):
>   File "/nix/store/xnd24xnqvc7c3a4712bjnql1f46cp2zn-wlr-layout-ui-1.6.10/bin/.wlrlui-wrapped", line 9, in <module>
>     sys.exit(main())
>              ^^^^^^
>   File "/nix/store/xnd24xnqvc7c3a4712bjnql1f46cp2zn-wlr-layout-ui-1.6.10/lib/python3.11/site-packages/wlr_layout_ui/__init__.py", line 30, in main
>     load()
>   File "/nix/store/xnd24xnqvc7c3a4712bjnql1f46cp2zn-wlr-layout-ui-1.6.10/lib/python3.11/site-packages/wlr_layout_ui/screens.py", line 96, in load
>     load_from_hyprctl()
>   File "/nix/store/xnd24xnqvc7c3a4712bjnql1f46cp2zn-wlr-layout-ui-1.6.10/lib/python3.11/site-packages/wlr_layout_ui/screens.py", line 52, in load_from_hyprctl
>     monitors = json.loads(subprocess.getoutput("hyprctl -j monitors all"))
>                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/lpi16513bai8kg2bd841745vzk72475x-python3-3.11.9/lib/python3.11/json/__init__.py", line 346, in loads
>     return _default_decoder.decode(s)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/lpi16513bai8kg2bd841745vzk72475x-python3-3.11.9/lib/python3.11/json/decoder.py", line 337, in decode
>     obj, end = self.raw_decode(s, idx=_w(s, 0).end())
>                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/lpi16513bai8kg2bd841745vzk72475x-python3-3.11.9/lib/python3.11/json/decoder.py", line 355, in raw_decode
>     raise JSONDecodeError("Expecting value", s, err.value) from None
> json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
> ```
What version of hyprland are you running? I tried with the stable 23.11 version (v0.32.3) and the unstable version (v0.39.1) and both worked for me.
