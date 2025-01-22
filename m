From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2: passthru images archives
Date: Wed, 22 Jan 2025 10:58:42 +0000
Message-ID: <375607.c2606924722@nixpkgs.nixlore.dev>
In-Reply-To: <375607@nixpkgs.nixlore.dev>
References: <375607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375607#issuecomment-2606924722
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests time out on `aarch64-linux`. The aarch64 machine seems really slow, just the image import takes much longer as on x86_64

aarch64: `level=info msg="Imported images from /var/lib/rancher/rke2/agent/images/rke2-images-canal.tar.zst in 6m31.297369156s"` 

vs 

x86_64: `level=info msg="Imported images from /var/lib/rancher/rke2/agent/images/rke2-images-canal.tar.zst in 21.971778254s""`

When I run the tests on a private aarch64-linux machine, the import takes only ~ 30 seconds and the tests complete successfully.
