From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option `services.postgresql.enableTCPIP` is confusing, does not allow disabling TCP/IP on localhost
Date: Sun, 27 Oct 2024 10:59:48 +0000
Message-ID: <346013.c2439967169@nixpkgs.nixlore.dev>
In-Reply-To: <346013@nixpkgs.nixlore.dev>
References: <346013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346013#issuecomment-2439967169
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too thought this would disabled all TCP/IP connections, only localhost too by the option name until noticing that it does infact not while looking at `netstat -nltp`.

This false assumption gives people a false sense of safety. They might configure other software with this false sense of safety in mind and then their security is broken.
