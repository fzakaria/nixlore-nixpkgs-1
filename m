From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-vm: implement `virtualization.tpm.provisioning`
Date: Thu, 12 Dec 2024 12:39:08 +0000
Message-ID: <364379.r2499359710@nixpkgs.nixlore.dev>
In-Reply-To: <364379@nixpkgs.nixlore.dev>
References: <364379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364379#pullrequestreview-2499359710
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Unfortunately, it creates yet another fragment in the QEMU test framework, @nikstur and me would prefer to see a split-up and overhaul of that module so that development of new knobs can become easier and less hard on the maintenance.

For now, I'm not planning to take this task until I see some changes in the governance ecosystem of the NixOS project. Henceforth, this is an approval on the technical contents.

I will leave it to Niklas to decide whether he can take the maintenance with that (or get help from you).

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
