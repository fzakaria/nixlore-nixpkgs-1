From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.eventlet: skip test_send_timeout
Date: Tue, 25 Feb 2025 15:53:49 +0000
Message-ID: <384147.c2682473274@nixpkgs.nixlore.dev>
In-Reply-To: <384147@nixpkgs.nixlore.dev>
References: <384147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384147#issuecomment-2682473274
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, this was targeting LLVM stuff but it seems the test is flakey regardless of LLVM
