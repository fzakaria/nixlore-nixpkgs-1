From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Tue, 30 Jul 2024 07:27:53 +0000
Message-ID: <328258.c2257661015@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2257661015
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vllm-project/vllm/blob/af647fb8b3ea9d910f7d1bc104af8986d048a8e2/CMakeLists.txt#L17

I'm tempted to patch this out and either replace the list with the current interpreter's version or replace the whole thing with an unwrapped `find_package`
