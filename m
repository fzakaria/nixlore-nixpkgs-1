From: "Kromtar" <Kromtar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Sun, 25 May 2025 16:08:04 +0000
Message-ID: <389088.c2907917330@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2907917330
X-GitHub-Login: Kromtar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**With the official release of version 25.05**, I started testing Podman's rootless mode [using oci-containers](https://search.nixos.org/options?channel=25.05&show=virtualisation.oci-containers.containers.%3Cname%3E.podman.user&from=0&size=50&sort=relevance&type=packages&query=oci-containers). Unfortunately, I have not been successful in using this declarative approach effectively.

I’ve tried several combinations of options and users; the problem always ends up being:
`systemd[1]: podman-test.service: Failed with result 'protocol'.`

As @nicomem mentioned, I am using home-manager to achieve my goals. I also came across [this project](https://github.com/SEIAROTg/quadlet-nix), which uses [Podman Quadlet](https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html).
