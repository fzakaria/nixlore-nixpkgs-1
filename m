From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Tue, 17 Jun 2025 05:10:01 +0000
Message-ID: <408590.c2978960464@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#issuecomment-2978960464
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed kivymd dependencies (needed kivy)
- Added new python packages asyncgui and asynckivy for kivymd dependencies
- Added optional Darwin dependencies to katrain (to match their pyproject.toml)
- Added tests/pythonImportsCheck where appropriate. Many tests involving kivy do not run due to lack of video output
- Added katrain nixos module to handle patching the katrain source with a nix store path to katago. There are multiple katago packages available (CPU, OpenCL, etc.) so it made sense to make it configurable. 
- Updated commits to match nixpkgs convention
