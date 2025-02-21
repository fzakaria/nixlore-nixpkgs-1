From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli-extensions.azure-devops: Could not start dynamically linked executable: .../artifacttool
Date: Fri, 21 Feb 2025 14:58:51 +0000
Message-ID: <383961.c2674779381@nixpkgs.nixlore.dev>
In-Reply-To: <383961@nixpkgs.nixlore.dev>
References: <383961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383961#issuecomment-2674779381
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Azure/azure-devops-cli-extension/blob/master/azure-devops/azext_devops/dev/common/artifacttool_updater.py#L37-L40

There is an env to set the artifacttool path in the devops extension. It will prevent the extension from downloading the binary.
