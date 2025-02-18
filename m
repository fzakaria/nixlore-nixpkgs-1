From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Tue, 18 Feb 2025 05:44:33 +0000
Message-ID: <357949.c2664668820@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-2664668820
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee thanks for the pointer on the URL to the latest `nixStatic` binary. For my use-cases (creating a container image with a statically linked Nix binary installed) this works:

```
curl -L https://hydra.nixos.org/job/nix/master/buildStatic.$(arch)-linux/latest/download-by-type/file/binary-dist -o /nix-bin
```

I imagine most people like myself are indifferent to building the binary and should be content fetching a pre-built copy. It'd be nice if there was a cleaner URL or if it was more easily discoverable that a statically linked version of the Nix binary exists (i.e. perhaps on the download page).

--- 

However, I'll leave this issue open for others who run into it -- and it'd probably be nice to get the issue resolved at some point.
