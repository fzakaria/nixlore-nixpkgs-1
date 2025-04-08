From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyqt6: build QtPdf module, remove unused feature flags
Date: Tue, 08 Apr 2025 16:51:58 +0000
Message-ID: <397111.c2787089849@nixpkgs.nixlore.dev>
In-Reply-To: <397111@nixpkgs.nixlore.dev>
References: <397111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397111#issuecomment-2787089849
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures: 
    calibre - seems like a flaky test, master fails for me too.
    gnss-sdr - broken on hydra https://hydra.nixos.org/job/nixpkgs/trunk/gnss-sdr.x86_64-linux
    hydrus - flaky test? built fine manually on this branch
    linien-gui - broken in hydra: https://hydra.nixos.org/job/nixpkgs/trunk/linien-gui.x86_64-linux
    glueviz - broken in hydra https://hydra.nixos.org/job/nixpkgs/trunk/
    trunk-recorder - broken in hydra https://hydra.nixos.org/job/nixpkgs/trunk/trunk-recorder.x86_64-linux
    unbook - see calibre
