From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph-osd-device-activation: a systemd service to trigger underlying LVM device activation
Date: Fri, 19 Jan 2024 12:20:31 +0000
Message-ID: <281924.c1900318640@nixpkgs.nixlore.dev>
In-Reply-To: <281924@nixpkgs.nixlore.dev>
References: <281924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281924#issuecomment-1900318640
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot review this PR, as I'm not using the NixOS Ceph service; we use our own NixOS service which does not use `ceph-volume` but writes systemd units explicitly (I dumped that as open source somewhere but want to make it available to NixOS in a more cleaned-up way eventually).
