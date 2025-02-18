From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Tue, 18 Feb 2025 06:35:34 +0000
Message-ID: <357949.c2664738399@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-2664738399
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed this URL scheme works on newer releases -- but it'd be nice to not have to know the major release number:

```
https://hydra.nixos.org/job/nix/maintenance-2.25/buildStatic.nix.$(arch)-linux/latest/download-by-type/file/binary-dist
```

So, if you have any other suggestions on getting the absolute latest version, I'd appreciate it :smile: Hydra is kind of a beast to navigate.
