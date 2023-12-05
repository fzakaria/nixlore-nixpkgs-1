From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Tue, 05 Dec 2023 15:37:01 +0000
Message-ID: <272269.c1841040203@nixpkgs.nixlore.dev>
In-Reply-To: <272269@nixpkgs.nixlore.dev>
References: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1841040203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is likely unable to find the graphics drivers for OpenGL support.

I'll expect `vainfo` to fail as well.
