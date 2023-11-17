From: "prokorpio" <prokorpio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05] Build failure: python3.10-jupyter-server
Date: Fri, 17 Nov 2023 16:41:25 +0000
Message-ID: <267916.c1816745681@nixpkgs.nixlore.dev>
In-Reply-To: <267916@nixpkgs.nixlore.dev>
References: <267916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267916#issuecomment-1816745681
X-GitHub-Login: prokorpio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.jupyterlab` is broken as well. I suppose all that are dependent on jupyter-server-2.0.6 has stopped working. 

Have you guys found any temporary workaround e.g. alternative jupyter-notebook package?
