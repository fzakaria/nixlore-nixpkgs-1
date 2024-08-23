From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Fri, 23 Aug 2024 06:59:07 +0000
Message-ID: <303262.c2306423232@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2306423232
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still experiencing

```
kaambl | Evaluated kaambl
kaambl | Building kaambl
kaambl | /nix/store/ccjy49f1x5gvdgsb9qmi7crl2n05hisj-nixos-system-kaambl-24.11.20240729.9f10e67
kaambl | Built "/nix/store/ccjy49f1x5gvdgsb9qmi7crl2n05hisj-nixos-system-kaambl-24.11.20240729.9f10e67"
kaambl | Pushing system closure
kaambl | Pushed system closure
kaambl | No pre-activation keys to upload
kaambl | Activating system profile
kaambl | Installing Lanzaboote to "/efi"...
kaambl | Collecting garbage...
kaambl | Successfully installed Lanzaboote.
kaambl | stopping the following units: systemd-modules-load.service, systemd-tmpfiles-resetup.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service
kaambl | activating the configuration...
kaambl | remounting /etc...
kaambl | mount: /tmp/tmp.uvOanRgx7X: /dev/loop0 already mounted or mount point busy.
kaambl |        dmesg(1) may have more information after failed mount system call.
kaambl | Moving mount
kaambl | Mounting beneath top mount
kaambl | Attaching mount /tmp/tmp.ShpAHKUkAh -> /etc
kaambl | Moving single attached mount
kaambl | Activation script snippet 'etc' failed (32)
kaambl | Failed to run activate script
kaambl | reloading user units for elen...
kaambl | Error: Failed to restart nixos-activation.service
kaambl | 
kaambl | Caused by:
kaambl |     Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
kaambl | restarting sysinit-reactivation.target
kaambl | Failed to restart sysinit-reactivation.target: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
kaambl | Error: Failed to get unit dbus-broker.service
kaambl | 
kaambl | Caused by:
kaambl |     Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
```
