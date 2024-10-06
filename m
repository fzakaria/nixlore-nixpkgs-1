From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: mark as known vulnerable
Date: Sun, 06 Oct 2024 04:34:44 +0000
Message-ID: <346797.c2395290345@nixpkgs.nixlore.dev>
In-Reply-To: <346797@nixpkgs.nixlore.dev>
References: <346797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346797#issuecomment-2395290345
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we regularly set `knownVulnerabilities` for EOL versions of cryptography libraries and highly complex and exposed software like browser engines and language runtimes, I'm not sure it makes sense for an emulator that was maintained until a few days
days ago with no known concrete vulnerabilities.

I guess it is highly complex code with a JIT engine exposed to semi-trusted input, so I can see the argument, but I feel like loading a ROM into an emulator is more like executing a binary file than loading a web page. Not sure. I'll think about this and I welcome the feedback of others as well.
