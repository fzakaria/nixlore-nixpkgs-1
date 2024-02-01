From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Thu, 01 Feb 2024 20:07:42 +0000
Message-ID: <262107.c1922146050@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1922146050
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, it can't find `env` in `PATH` even though I've added `coreutils` to `nativeBuildInputs`, and that same solution has worked for all other programs needed during check (`strace`, `which`, ...)
