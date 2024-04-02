From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 02 Apr 2024 08:36:12 +0000
Message-ID: <296679.c2031403082@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2031403082
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated my "suggestion" branch:

https://github.com/Ramblurr/nixpkgs/commit/207e32fc11d150badfe7fd1c0ddc7fdf74dd522c

* Added working nixos module test (which passes)
    * I just hardcoded a pre-generated config yaml, which is sufficient for the test to pass.
* Added a `ocis.md` module documentation
* Added the systemd hardening settings


Edit:

* Added lib.mdDoc docstrings
* mentioned extra config files like `proxy.yaml` in cfg.configDir docstring
