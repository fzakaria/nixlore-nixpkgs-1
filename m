From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 12:03:21 +0000
Message-ID: <269518.c2020243692@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2020243692
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gui app is a superset of the non-gui app.
I am working on updating the mouse-actions module to:
- add the package to systemPackages
- create a oneshot systemd user service to launch the program
- add pkgs.programs.mouse-actions.package for overriding.
  - maybe instead of this we could have a gui=true; option
