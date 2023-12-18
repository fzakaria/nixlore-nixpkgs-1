From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Mon, 18 Dec 2023 00:32:10 +0000
Message-ID: <275092.r1785575948@nixpkgs.nixlore.dev>
In-Reply-To: <275092@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#pullrequestreview-1785575948
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
❯ NIX_PATH= nix build --refresh -I nixpkgs=flake:github:al3xtjames/nixpkgs/pcl-cudaPackages-update -f '<nixpkgs>' --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }' -L pcl --print-out-paths 
/nix/store/wdrpmnri6inqlh615gzsc1jf6ldhf26y-pcl-1.13.0
```
LGTM. Waiting for ofborg an merging

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
