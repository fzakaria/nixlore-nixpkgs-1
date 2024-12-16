From: "acmelabrat" <acmelabrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_6_12: Set kvm.enable_virt_at_load to false by default
Date: Mon, 16 Dec 2024 09:19:26 +0000
Message-ID: <364860.c2545029450@nixpkgs.nixlore.dev>
In-Reply-To: <364860@nixpkgs.nixlore.dev>
References: <364860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364860#issuecomment-2545029450
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is upstream even aware of the issue? Is working around it on our end really necessary?

It was not my first instinct to file a bug upstream, but it came to mind a bit later. What made me hesitant is that I am not sure if this is even considered a bug and that a potential fix is maybe months away. In total the probability seems low that this is changed upstream.

Opened https://bugzilla.kernel.org/show_bug.cgi?id=219602 regardless :slightly_smiling_face:
