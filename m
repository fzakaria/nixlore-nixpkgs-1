From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Sat, 03 May 2025 10:48:08 +0000
Message-ID: <403529.c2848566618@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#issuecomment-2848566618
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/14809789627/job/41583072243#step:7:1515

Thanks! I will take a look.

---

**Update**: I am unable to reproduce it

```sh
› nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/bhiwv7346m46p0xir6wk8xiz9k5gvj76-source`

› nix build --rebuild .#python313Packages.essentials-openapi

› nix build --rebuild .#python313Packages.neoteroi-mkdocs   
```
