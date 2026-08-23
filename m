From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptsetup fails to open partition with TPM
Date: Sun, 23 Aug 2026 19:04:43 +0000
Message-ID: <282526.c5387914117@nixpkgs.nixlore.dev>
In-Reply-To: <282526@nixpkgs.nixlore.dev>
References: <282526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282526#issuecomment-5387914117
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on this: Updated to `26.05`:

```
# Trying to load libcryptsetup-token-systemd-fido2.so.
# libcryptsetup-token-systemd-fido2.so: cannot open shared object file: No such file or directory
No usable token is available.
# Releasing crypt device /dev/nvme0n1p3 context.
# Releasing device-mapper backend.
# Closing read only fd for /dev/nvme0n1p3.
Command failed with code -1 (wrong or missing parameters).
```


```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260717.293d6ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/np2w09kxd4hy2qw4swcnxnm77axim29k-source`
```

With this error, I think this is a duplicate now.
