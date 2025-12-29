From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Mon, 29 Dec 2025 11:01:33 +0000
Message-ID: <410857.c3696182640@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-3696182640
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just ran into this same on 25.11, and similarly no Delegate=yes is **not** set per default, tacking that on helped.
