From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `man` page of `GNU parallel`
Date: Mon, 11 Dec 2023 22:24:53 +0000
Message-ID: <273650.c1850989259@nixpkgs.nixlore.dev>
In-Reply-To: <273650@nixpkgs.nixlore.dev>
References: <273650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273650#issuecomment-1850989259
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `nix shell nixpkgs#parallel` you should enter a shell where `man` works. Make sure your config looks like this:

```nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    parallel
  ];
}
```
