From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 19:56:19 +0000
Message-ID: <272340.c1846015370@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1846015370
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking through sourcegraph OVMFFull is used in a number of personal repos...

I suspect a sizeable fraction of people are using `OVMFFull` because they need to override the defaults to enable SecureBoot/TPM and the `virtualisation.libvirtd.qemu.ovmf.packages` description shows `pkgs.OVMFFull.fd` as an example override.  If the OVMFSecure patch goes through, I would also like to update the example to `pkgs.OVMFSecure.fd`.

Btw, is `OVMFSecure` a good name for this?  Should it be `OVMFTpm`?  The real point of this attribute is to include whatever Windows needs, not to imply heightened security in the `tlsSupport` sense.
