From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: add python bindings
Date: Fri, 20 Oct 2023 19:53:08 +0000
Message-ID: <261150.c1773316269@nixpkgs.nixlore.dev>
In-Reply-To: <261150@nixpkgs.nixlore.dev>
References: <261150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261150#issuecomment-1773316269
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then enable python in the normal `libfive` package, then also use ~~`toPythonAppilication`~~ `toPythonModule` and override `python3Packages` with `self`, to make sure you make `libfive` available for all python versions.
