From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is linting a build error in writers.writePython3?
Date: Tue, 13 Feb 2024 13:59:37 +0000
Message-ID: <269811.c1941583598@nixpkgs.nixlore.dev>
In-Reply-To: <269811@nixpkgs.nixlore.dev>
References: <269811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269811#issuecomment-1941583598
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add `# flake8: noqa` to your script.
https://flake8.pycqa.org/en/3.0.1/user/ignoring-errors.html#ignoring-entire-files
