From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Handling multiple versions of CUDA libraries in the same closure
Date: Sun, 15 Sep 2024 18:59:04 +0000
Message-ID: <341650.c2351746730@nixpkgs.nixlore.dev>
In-Reply-To: <341650@nixpkgs.nixlore.dev>
References: <341650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341650#issuecomment-2351746730
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, note that for this particular test we don't even have to interact with ld.so in any particular way, we just verify that the program does not crash when using two potentially conflicting modules
