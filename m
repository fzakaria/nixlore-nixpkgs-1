From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Fri, 16 May 2025 23:04:18 +0000
Message-ID: <404027.c2887818504@nixpkgs.nixlore.dev>
In-Reply-To: <404027@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#issuecomment-2887818504
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Now it builds (for real)

![2025-05-16-190306_hyprshot](https://github.com/user-attachments/assets/5c9f3b3a-5ab1-4f6e-95cb-48eccfce18eb)

```
nix-build -A postgresql17Packages.omnigres
nix-build -A postgresql17Packages.omnigres.passthru.tests
```
