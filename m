From: "hensou" <hensou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Thu, 18 Jan 2024 10:03:27 +0000
Message-ID: <279870.c1898164868@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-1898164868
X-GitHub-Login: hensou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @AkechiShiro, thanks and sorry for my late reply.
I don't remember  installing `bicep` specifically, at first I thought it was installed together with the `azure-cli`, but since I also installed `vscode` and the `azure bicep extensions` there is a chance that `vscode` executed `az bicep install`.

It is interesting that from within `vscode` it does work properly, it just when I try to use it from the cli that provokes this error.

I guess for now the only option is to wait right?
