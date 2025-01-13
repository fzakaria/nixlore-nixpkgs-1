From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aide-ide: init at 1.96.2.25010
Date: Mon, 13 Jan 2025 01:51:54 +0000
Message-ID: <372824.c2586039718@nixpkgs.nixlore.dev>
In-Reply-To: <372824@nixpkgs.nixlore.dev>
References: <372824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372824#issuecomment-2586039718
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the vet nixpkgs failed because:
```
- pkgs/by-name/ai/aide-ide: File package.nix at line 39 contains the path expression "../../../applications/editors/vscode/generic.nix" which may point outside the directory of that package.
```

But I think it's needed as in the past, new packages can only be added in the pkgs/by-name. 
Any one have a suggestion on how I can approach this?
