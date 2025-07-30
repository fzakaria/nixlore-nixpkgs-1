From: "andreshungbz" <andreshungbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker[-compose]: docker-compose fails to find or use installed docker plugins such as buildx
Date: Wed, 30 Jul 2025 19:13:54 +0000
Message-ID: <424333.c3137535340@nixpkgs.nixlore.dev>
In-Reply-To: <424333@nixpkgs.nixlore.dev>
References: <424333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424333#issuecomment-3137535340
X-GitHub-Login: andreshungbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this might be somewhat related, but I've noticed that the `docker compose` and `docker buildx` commands are giving an error that they're not Docker commands. I've switched between the current stable and unstable branches to no avail. The plugins do seem to be recognized, given this output in `docker info`:

```
Client:
 Version:    27.5.1
 Context:    default
 Debug Mode: false
 Plugins:
  buildx: Docker Buildx (Docker Inc.)
    Version:  v0.23.0
    Path:     /nix/store/n1xyy00gjxy4vlmjgfcj64kngz1jz9n4-docker-plugins/libexec/docker/cli-plugins/docker-buildx
  compose: Docker Compose (Docker Inc.)
    Version:  2.36.0
    Path:     /nix/store/n1xyy00gjxy4vlmjgfcj64kngz1jz9n4-docker-plugins/libexec/docker/cli-plugins/docker-compose
```
