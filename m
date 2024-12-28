From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: support `doas`
Date: Sat, 28 Dec 2024 10:07:26 +0000
Message-ID: <366527.c2564287112@nixpkgs.nixlore.dev>
In-Reply-To: <366527@nixpkgs.nixlore.dev>
References: <366527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366527#issuecomment-2564287112
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given how simple the interface for `sudo` is and how ubiquitous its usage is for purposes of privilege escalation is; anyone not using the `sudo` implementation will probably have to use the shim anyways at some point.
