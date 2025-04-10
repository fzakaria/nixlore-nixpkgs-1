From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 14:39:35 +0000
Message-ID: <397658.c2793903430@nixpkgs.nixlore.dev>
In-Reply-To: <397658@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#issuecomment-2793903430
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things to fix:
- [x] `fmpy simulate` fail on dlopen
- [x] Webapp impl not compat with current dash API: https://github.com/CATIA-Systems/FMPy/issues/756
- [x] Pyside6 GUI is not generated during build; manual uic call required?
- [x] Handle build_remoting.py
- [x] cleanup pyproject.toml artifact override
- [x] Adhere to [commit message format](https://github.com/NixOS/nixpkgs/pull/397658#pullrequestreview-2756438891)
