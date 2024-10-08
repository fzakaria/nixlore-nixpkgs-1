From: "LFTPadilla" <LFTPadilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom quits immediately with `INTERPRETER PANIC - Unable to load font`
Date: Tue, 08 Oct 2024 15:55:54 +0000
Message-ID: <341200.c2400232672@nixpkgs.nixlore.dev>
In-Reply-To: <341200@nixpkgs.nixlore.dev>
References: <341200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341200#issuecomment-2400232672
X-GitHub-Login: LFTPadilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @pacjo, did you find the solution or a workaround? I am in the same situation

$ nix-shell -p nix-info --run "nix-info -m"                                        
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`

Thanks for opening the issue.
