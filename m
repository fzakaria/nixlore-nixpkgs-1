From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking between docker containers fails unless ~~firewall~~ checkReversePath is disabled
Date: Tue, 10 Dec 2024 08:45:49 +0000
Message-ID: <298165.c2530831809@nixpkgs.nixlore.dev>
In-Reply-To: <298165@nixpkgs.nixlore.dev>
References: <298165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298165#issuecomment-2530831809
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mo, 09. Dez 06:14, wedens wrote:
> I'm not sure whether it's the same issue,  but I can't access the host from a container (that's not on the `host` network) unless I disable the firewall. `networking.firewall.checkReversePath = false;` and adding `docker0` to `networking.firewall.trustedInterfaces` doesn't fix the problem.

i have exactly the same problem. on a pretty vanilla nixos system
without any other firewall configuration or changes. the docker
container cant reach published docker ports on the host.
