From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 10.9.0 -> 10.10.0
Date: Tue, 10 Dec 2024 16:58:56 +0000
Message-ID: <363499.c2532289946@nixpkgs.nixlore.dev>
In-Reply-To: <363499@nixpkgs.nixlore.dev>
References: <363499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363499#issuecomment-2532289946
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I am getting segfaults in libvirtd when starting VMs via `virsh -c qemu:///system`, reverting this update resolves. Possibly related upstream issue: https://gitlab.com/libvirt/libvirt/-/issues/715
