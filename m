From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Fri, 19 Jan 2024 12:02:21 +0000
Message-ID: <281924.c1900291070@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#issuecomment-1900291070
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before going into detail about formatting, I'd first like to understand why this is necessary, and whether that approach is the right one. We call a low-level plumbing command, in a systemd unit, with a --no-systemd cmdline argument. This sounds wrong.

I wonder if LVM or ceph are supposed to provide some udev rules that normally take care of that?
