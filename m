From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mnemosyne:_2.7.2_=E2=86=92_2.10.1?=
Date: Tue, 21 Nov 2023 03:36:32 +0000
Message-ID: <268724.c1820161233@nixpkgs.nixlore.dev>
In-Reply-To: <268724@nixpkgs.nixlore.dev>
References: <268724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268724#issuecomment-1820161233
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may upgrade the version to 2.11 and replace your `src` with
```
  src = pkgs.fetchFromGitHub {
    owner = "mnemosyne-proj";
    repo = "mnemosyne";
    rev = version;
    hash = "sha256-McTeZuqWO/cPRW/ojVSgLBBtBniYwcIjUbmQF1aB4cQ=";
  };
```
I managed to build the 2.11 version, while having the error when executing it:
```
  File "/nix/store/jy162ka72j6y050s2rqj93cp8amzrip9-mnemosyne-2.11/lib/python3.11/site-packages/mnemosyne/pyqt_ui/main_wdgt.py", line 8, in <module>
    from mnemosyne.pyqt_ui.ui_main_wdgt import Ui_MainWdgt
 ModuleNotFoundError: No module named 'mnemosyne.pyqt_ui.ui_main_wdgt'
```
Do you have any idea to solve it?
