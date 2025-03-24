From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {llvm,triton-llvm}: fix nondeterministic hang
Date: Mon, 24 Mar 2025 13:05:57 +0000
Message-ID: <392651.c2748072077@nixpkgs.nixlore.dev>
In-Reply-To: <392651@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651#issuecomment-2748072077
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to reproduce this issue. Tests pass after a few minutes. Limiting the lit jobs for me would severely slow LLVM builds down.
