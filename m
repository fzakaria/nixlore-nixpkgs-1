From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Sun, 09 Feb 2025 16:56:22 +0000
Message-ID: <378937.c2646404152@nixpkgs.nixlore.dev>
In-Reply-To: <378937@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#issuecomment-2646404152
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition to setting `npmRebuildFlags`, the `noBrokenSymlinks` check is quite strict, hence the broken symlinks in the package are now an error (#380227).
> 
> Hence you'll have to somehow correct or remove the following dangling symlinks:

IIUC, we are not using `pnpm` here, but could the reason (and possibly the solution as well) be similar to #380532?
