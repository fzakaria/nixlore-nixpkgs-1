From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-vm: implement `virtualization.tpm.provisioning`
Date: Thu, 12 Dec 2024 03:16:39 +0000
Message-ID: <364379.c2537717206@nixpkgs.nixlore.dev>
In-Reply-To: <364379@nixpkgs.nixlore.dev>
References: <364379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364379#issuecomment-2537717206
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit I've added a test to showcase the use of the provisioning mechanism.
I'm not convinced I see the value of such a test beside demonstrating the purpose of the option though.

But essentially this provides a mock EK, having an EK is required to leverage nixosTests for end to end tests relying on remote attestation and activate credentials mechanisms.
