From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R: no cairo support on `aarch64-darwin`
Date: Mon, 31 Mar 2025 20:28:04 +0000
Message-ID: <394997.c2767324539@nixpkgs.nixlore.dev>
In-Reply-To: <394997@nixpkgs.nixlore.dev>
References: <394997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394997#issuecomment-2767324539
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main line of interest in the logs is this one:
```
checking whether cairo including pango is >= 1.2 and works... no
```
