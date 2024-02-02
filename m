From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 02 Feb 2024 03:39:04 +0000
Message-ID: <262107.c1922749235@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1922749235
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `env` is clearly in the `PATH`: "https://logs.ofborg.org/?key=nixos/nixpkgs.262107&attempt_id=4ba24723-0121-4e76-b1dc-e087c3a8d1f9". And why wouldn't it be...

I'll keep debugging some more but it's a very frustrating process because I have a hard time reproducing an ofborg runner. It'd be nice if there were an .iso or a nixos config or something like that which I could just load locally to play around with :/
