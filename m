From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.torch-geometric: disable tests failing on python 3.13
Date: Tue, 04 Mar 2025 19:07:13 +0000
Message-ID: <387027.c2698642030@nixpkgs.nixlore.dev>
In-Reply-To: <387027@nixpkgs.nixlore.dev>
References: <387027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387027#issuecomment-2698642030
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does pass the build, but I'm not convinced it will work at runtime, considering it is a py3.13 compat issue for I assume https://docs.python.org/3/library/io.html and Dynamo.
