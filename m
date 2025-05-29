From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 2.36.0 -> 2.37.1
Date: Thu, 29 May 2025 13:30:16 +0000
Message-ID: <408925.c2919404660@nixpkgs.nixlore.dev>
In-Reply-To: <408925@nixpkgs.nixlore.dev>
References: <408925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408925#issuecomment-2919404660
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notably, this introduces a command to generate sort of lockfile using [`compose.override.yaml`](https://docs.docker.com/compose/how-tos/multiple-compose-files/merge/): https://github.com/docker/compose/pull/12843
