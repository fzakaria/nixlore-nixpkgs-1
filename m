From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: podman-remote
Date: Mon, 23 Sep 2024 22:13:41 +0000
Message-ID: <335021.c2369617846@nixpkgs.nixlore.dev>
In-Reply-To: <335021@nixpkgs.nixlore.dev>
References: <335021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335021#issuecomment-2369617846
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem necessary to install podman-remote for your use case. 

See the following statement in the [Podman Docs](https://github.com/containers/podman/blob/main/docs/tutorials/remote_client.md#client-machine): 
_If you already have Podman installed, you do not need to install podman-remote._
