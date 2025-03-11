From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psst: add darwin support; unstable-2024-10-24 -> 0-unstable-2025-02-22
Date: Tue, 11 Mar 2025 07:50:52 +0000
Message-ID: <359804.c2713033012@nixpkgs.nixlore.dev>
In-Reply-To: <359804@nixpkgs.nixlore.dev>
References: <359804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359804#issuecomment-2713033012
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![psst](https://github.com/user-attachments/assets/ae267c91-b9ce-4c97-bd4a-4c8e63c02988)

Tested in configuration.nix with:
```nix
nixpkgs.overlays = [
  (self: super: {
    pkgsLocal = import /home/nixpkgs {
      inherit (super.stdenv) system;
    };
    psst = self.pkgsLocal.psst;
  })
];

systemPackages = with pkgs; [ psst ];
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 359804`

Logs: https://github.com/KSJ2000/nixpkgs-review-gha/actions/runs/13769243944

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- psst

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- psst

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- psst

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- psst

@samuela This pull request has probably been lost and forgotten in the sea of PRs. Lets ask @FliegendeWurst to take a look at it.
