From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: Bus error (core dumped)
Date: Fri, 12 Jul 2024 01:29:24 +0000
Message-ID: <312266.c2224255754@nixpkgs.nixlore.dev>
In-Reply-To: <312266@nixpkgs.nixlore.dev>
References: <312266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312266#issuecomment-2224255754
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it doesn't open and there's no error message...
`zed-editor` does appear in running processes.
And running `zed --foreground` again says it's already running.
But it shows no command line output/error, nor any GUI window.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240709.feb2849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source`
```
