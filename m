From: "multivac61" <multivac61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nlohmann_json` not included in include directories when generating `compile_commands.json`
Date: Wed, 29 May 2024 13:53:56 +0000
Message-ID: <315641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315641
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using nix to build a toy example that includes `nlohmann_json` I am unable to generate the accurate `nlohmann_json` include directories (provided by the nix build).


### Steps to reproduce
Please see the attached repo for reproducible example of the issue: https://github.com/multivac61/nlohmann_json_nix_bug


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"aarch64-darwin"`                                   
- host os: `Darwin 23.5.0, macOS 14.5`                         
- multi-user?: `yes`                                           
- sandbox: `no`                                                
- version: `nix-env (Nix) 2.22.1`                              
- channels(root): `"unstable"`                                 
- nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`

and 

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.05 (Uakari), 24.05.20240517.4a6b83b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0aavdx9m5ms1cj5pb1dx0brbrbigy8ij-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315641
