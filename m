From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: make bpfSupport optional
Date: Sat, 27 Jul 2024 19:44:34 +0000
Message-ID: <330488.c2254237386@nixpkgs.nixlore.dev>
In-Reply-To: <330488@nixpkgs.nixlore.dev>
References: <330488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330488#issuecomment-2254237386
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the option should be named `withBpf` instead of `bpfSupport`. It's not about ananicy-cpp supporting bpf or not, but whether bpf is enabled for ananicy-cpp.
