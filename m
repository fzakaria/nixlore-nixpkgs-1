From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Containers/toolbox seems broken
Date: Fri, 05 Jul 2024 12:43:03 +0000
Message-ID: <324804.c2210811788@nixpkgs.nixlore.dev>
In-Reply-To: <324804@nixpkgs.nixlore.dev>
References: <324804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324804#issuecomment-2210811788
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I workaround the issue successfully, but it seems I should describe it in a bit more details, there was another image in docker that was blocking the deletion of the image in the podman side, it seems.

I manually deleted the fedora one, and used `docker rm archlinux-toolbox` to remove the arch container and finally deleted the image using `podman rmi`
