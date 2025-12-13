From: "monosans" <monosans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker[-compose]: docker-compose fails to find or use installed docker plugins such as buildx
Date: Sat, 13 Dec 2025 21:20:46 +0000
Message-ID: <424333.c3649822330@nixpkgs.nixlore.dev>
In-Reply-To: <424333@nixpkgs.nixlore.dev>
References: <424333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424333#issuecomment-3649822330
X-GitHub-Login: monosans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to <https://github.com/NixOS/nixpkgs/commit/5d6bdbddb4695a62f0d00a3620b37a15275a5093> I can not build dockerfiles which use buildx syntax:
```
the --mount option requires BuildKit. Refer to https://docs.docker.com/go/buildkit/ to learn how to build images with BuildKit enabled
```
