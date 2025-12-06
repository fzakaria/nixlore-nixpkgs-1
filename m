From: "JushBJJ" <JushBJJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Sat, 06 Dec 2025 08:21:39 +0000
Message-ID: <405920.c3619742416@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#issuecomment-3619742416
X-GitHub-Login: JushBJJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dangerzone is perfectly working on my end, no podman issues like shown above. the only error that happens after converting the pdf is this:
```
[INFO] [doc qWNI1d] 100% Successfully converted document
[DEBUG] Marking doc qWNI1d as 'safe'
Traceback (most recent call last):
  File "/nix/store/aj693h5xz23snm03zc2wqr0sfr6jr41d-dangerzone-0.9.1/lib/python3.13/site-packages/dangerzone/gui/main_window.py", line 1344, in all_done
    self.dangerzone.open_pdf_viewer(self.document.output_filename)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/aj693h5xz23snm03zc2wqr0sfr6jr41d-dangerzone-0.9.1/lib/python3.13/site-packages/dangerzone/gui/logic.py", line 83, in open_pdf_viewer
    args = shlex.split(self.pdf_viewers[self.settings.get("open_app")])
                       ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
KeyError: ''
```
