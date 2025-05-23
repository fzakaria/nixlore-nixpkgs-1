From: "quiode" <quiode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Fri, 23 May 2025 15:38:12 +0000
Message-ID: <353059.c2904860009@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2904860009
X-GitHub-Login: quiode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone needs a fix right now:

1. Pin `https://github.com/quiode/nixpkgs/tree/docker-hotfix` as nixpkgs (is set to `25.05`)
2. set docker to `docker_28`: `virtualisation.docker.package = pkgs.docker_28;`
