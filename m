From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Fri, 09 May 2025 14:28:15 +0000
Message-ID: <371737.c2866766441@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2866766441
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently having a few tests failling with qtile 0.31.0 (from qtile-extras):
> 
> ```
> > =========================== short test summary info ============================
> > FAILED test/widget/test_alsawidget.py::test_no_icons[1-x11-alsa_manager0] - AssertionError: retry failed!
> > FAILED test/widget/test_image.py::test_no_image[1-x11-image_manager0] - assert []
> > FAILED test/widget/test_syncthing.py::test_syncthing_no_api_key[1-x11-syncthing_manager0-True] - assert []
> > FAILED test/widget/test_syncthing.py::test_syncthing_http_error[1-x11-error] - assert []
> > = 4 failed, 311 passed, 1 skipped, 80 deselected, 2 xfailed, 126 warnings in 107.75s (0:01:47) =
> ```

already talked to elparaguayo about them, it's issue on Qtile-Extras side, not nix side

![image](https://github.com/user-attachments/assets/6e2a0040-db70-40ae-ae43-7b1324aea142)
