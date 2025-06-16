From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.testcontainers: 4.10.0 -> 4.11.0
Date: Mon, 16 Jun 2025 13:11:16 +0000
Message-ID: <417242.c2976600809@nixpkgs.nixlore.dev>
In-Reply-To: <417242@nixpkgs.nixlore.dev>
References: <417242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417242#issuecomment-2976600809
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot check the import of `testcontainers.core.container` as it now yields:
```
docker.errors.DockerException: Error while fetching server API version: ('Connection aborted.', FileNotFoundError(2, 'No such file or directory')
```
