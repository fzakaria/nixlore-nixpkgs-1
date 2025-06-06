From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vanta Agent
Date: Fri, 06 Jun 2025 11:41:38 +0000
Message-ID: <327619.c2948986650@nixpkgs.nixlore.dev>
In-Reply-To: <327619@nixpkgs.nixlore.dev>
References: <327619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327619#issuecomment-2948986650
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@paholg](https://github.com/paholg) it looks like [tscolari/nixpkgs@`main`/pkgs/vanta](https://github.com/tscolari/nixpkgs/tree/main/pkgs/vanta?rgh-link-date=2025-05-13T12%3A37%3A18.000Z) works from the Vanta side now. There were a few tricks to make it work (e.g. mount a fake `os-release` to make it believe it's Ubuntu and to give it enough permissions in the procfs). I could try to make a PR to nixkgs, but I'm not sure what would be the best way to handle the `vanta.conf` - right now I'm manually creating it.

@tscolari could you give (here or in your module code) a redacted example on the content of the files you are managing manually?
