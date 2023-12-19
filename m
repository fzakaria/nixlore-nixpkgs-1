From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: 12.2.0 -> 12.2.2
Date: Tue, 19 Dec 2023 18:24:01 +0000
Message-ID: <275313.c1863275622@nixpkgs.nixlore.dev>
In-Reply-To: <275313@nixpkgs.nixlore.dev>
References: <275313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275313#issuecomment-1863275622
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build -I nixpkgs=flake:github:timothyklim/nixpkgs/master -f '<nixpkgs>' --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; }' cudaPackages_12_2.cudatoolkit --print-out-paths 
/nix/store/mnr04163r454zh0rpbpgqilcy8yngir1-cudatoolkit-12.2.2
```
Waiting just for Ofborg
