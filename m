From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Mon, 29 Jul 2024 00:16:38 +0000
Message-ID: <330736.c2254723116@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2254723116
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. The original PR says:

> * Added a `pythonPackages.qt6` override so that qt6 modules using are built with the correct `python` version when a Python module (e.g. `pyside6`) is built with a different Python package (e.g. `python311`).

but I’m not sure I understand – isn’t the Python just used to run build tools for the Qt build? Does the Python version used “leak” to the outside in any way that matters?
