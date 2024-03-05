From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: virtualbox-kvm
Date: Tue, 05 Mar 2024 12:59:22 +0000
Message-ID: <290039.c1978725585@nixpkgs.nixlore.dev>
In-Reply-To: <290039@nixpkgs.nixlore.dev>
References: <290039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290039#issuecomment-1978725585
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Virtualbox KVM has been packaged as `pkgs.virtualboxKvm` in unstable. You can also use:

```
virtualisation.virtualbox.host = {
  enable = true;
  enableKvm = true;

  enableHardening = false;
  addNetworkInterface = false;
}
```
