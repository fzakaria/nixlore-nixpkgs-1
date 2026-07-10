From: "controlrepo" <controlrepo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: userspace networking DNS broken when network has dns_enabled=true
Date: Fri, 10 Jul 2026 13:16:42 +0000
Message-ID: <290281.c4935718654@nixpkgs.nixlore.dev>
In-Reply-To: <290281@nixpkgs.nixlore.dev>
References: <290281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290281#issuecomment-4935718654
X-GitHub-Login: controlrepo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Necro, I know :)

I just stumbled upon this thread and I'm happy to confirm it's very much NOT NixOS' fault -- I see exactly the same symptoms on Fedora 43 with (rootless) podman 5.8.2

I bet one day the much famed docker replacement, podman, will be able to conduct such a complex, modern task: name resolution ;)

Thank you all for NixOS, by the way, and have a great day!
