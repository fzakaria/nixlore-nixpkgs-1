From: "tscolari" <tscolari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Vanta Agent
Date: Tue, 13 May 2025 12:37:18 +0000
Message-ID: <327619.c2876342285@nixpkgs.nixlore.dev>
In-Reply-To: <327619@nixpkgs.nixlore.dev>
References: <327619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327619#issuecomment-2876342285
X-GitHub-Login: tscolari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paholg it looks like https://github.com/tscolari/nixpkgs/tree/main/pkgs/vanta works from the Vanta side now.
There were a few tricks to make it work (e.g. mount a fake `os-release` to make it believe it's Ubuntu and to give it enough permissions in the procfs).
I could try to make a PR to nixkgs, but I'm not sure what would be the best way to handle the `vanta.conf` - right now I'm manually creating it.
