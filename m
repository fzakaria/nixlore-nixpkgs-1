From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opensnitch: fix eval for `services.opensnitch.settings.ProcMonitorMethod` different than default (`ebpf`)
Date: Fri, 27 Dec 2024 22:05:04 +0000
Message-ID: <368415.c2564059727@nixpkgs.nixlore.dev>
In-Reply-To: <368415@nixpkgs.nixlore.dev>
References: <368415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368415#issuecomment-2564059727
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the ebpf opensnitch kernel module requires `debugfs=on`, opensnitch on ebpf is currently incompatible with the hardened profile. This fix is required to allow using opensnitch with the hardened profile again.
