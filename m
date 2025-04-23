From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.6.1 -> 2.7.0
Date: Wed, 23 Apr 2025 18:05:38 +0000
Message-ID: <400523.c2825110827@nixpkgs.nixlore.dev>
In-Reply-To: <400523@nixpkgs.nixlore.dev>
References: <400523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400523#issuecomment-2825110827
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay what the hell... The thing that is failing is an `import sys` line? I am so confused now

No, the python interpreter itself segfaults, so what you see in the log is the invocation command.
