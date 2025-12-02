From: "snoopdouglas" <snoopdouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker[-compose]: docker-compose fails to find or use installed docker plugins such as buildx
Date: Tue, 02 Dec 2025 10:56:58 +0000
Message-ID: <424333.c3601432440@nixpkgs.nixlore.dev>
In-Reply-To: <424333@nixpkgs.nixlore.dev>
References: <424333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424333#issuecomment-3601432440
X-GitHub-Login: snoopdouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to still be a problem in 25.11:

```
~/R/p (main) > docker compose build
WARN[0000] Docker Compose is configured to build using Bake, but buildx isn't installed
[...]
```
