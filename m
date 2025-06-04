From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.9 -> 1.7.0.0
Date: Wed, 04 Jun 2025 08:35:43 +0000
Message-ID: <412616.c2939126789@nixpkgs.nixlore.dev>
In-Reply-To: <412616@nixpkgs.nixlore.dev>
References: <412616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412616#issuecomment-2939126789
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, i finally got around to taking a look now. It seems audit backend complaisn about `auditctl` not being a valid command (likely needs to enable audit in the opensnitch module if os is set to audit), ebpf complains about kernel version. Investigating, hopefully i will be able to fix it.
