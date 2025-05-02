From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: oil-git-status
Date: Fri, 02 May 2025 05:46:22 +0000
Message-ID: <403546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403546
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comes from: https://github.com/refractalize/oil-git-status.nvim

Starting point?

```nix
(pkgs.vimUtils.buildVimPlugin {
      name = "oil-git-status";
      src = pkgs.fetchFromGitHub {
        owner = "refractalize";
        repo = "oil-git-status.nvim";
        rev = "4b5cf53842c17a09420919e655a6a559da3112d7";
        hash = "sha256-V1tR6U3SAufrPwjSmVXIfhWyaDcF/I48/r2nuCc1/Ms=";
      };
      dependencies = [ pkgs.vimPlugins.oil-nvim ];
    })
```

I'm not comfortable enough in Nix to do this myself. Guidance would be great.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403546
