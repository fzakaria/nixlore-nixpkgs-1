From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mnemosyne:_2.7.2_=E2=86=92_2.10.1?=
Date: Tue, 21 Nov 2023 08:59:04 +0000
Message-ID: <268724.c1820494085@nixpkgs.nixlore.dev>
In-Reply-To: <268724@nixpkgs.nixlore.dev>
References: <268724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268724#issuecomment-1820494085
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to build the 2.11 version, while having the error when executing it:
>
> ```
>   File "/nix/store/jy162ka72j6y050s2rqj93cp8amzrip9-mnemosyne-2.11/lib/python3.11/site-packages/mnemosyne/pyqt_ui/main_wdgt.py", line 8, in <module>
>     from mnemosyne.pyqt_ui.ui_main_wdgt import Ui_MainWdgt
>  ModuleNotFoundError: No module named 'mnemosyne.pyqt_ui.ui_main_wdgt'
> ```
>
> Do you have any idea to solve it?

:D
When I said "I couldn't figure out how to build the GitHub repo with NixOS", I meant exactly that - I could build a package, but not in a way that it would work. I'm as stuck as you are. Meanwhile, 2.10.1 works quite nicely, so we could merge this one, making Mnemosyne usable until we figure out 2.11.
