From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Wed, 14 Aug 2024 01:28:43 +0000
Message-ID: <334274.c2287659326@nixpkgs.nixlore.dev>
In-Reply-To: <334274@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#issuecomment-2287659326
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Git commit message does not include the release notes in the commit message body. Please, include it.

I added a link to the Kata Containers release notes for this version.

> Does this only build for amd64? I ask because the kata-images are only downloaded for amd64. Can/should this be reflected in meta.platforms somehow or can we also make this work on aarch64?

Kata also provides images for aarch64, PowerPC, and (for some reason) IBM System/390. I think we might as well support the aarch64 one, although I believe macOS lacks the virtualization support to run something like this. Some people run Kubernetes clusters on Raspberry Pis :P
