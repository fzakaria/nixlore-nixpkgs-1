From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: add missing dependencies for --gpu flag support
Date: Tue, 04 Jun 2024 09:09:12 +0000
Message-ID: <312599.c2147005975@nixpkgs.nixlore.dev>
In-Reply-To: <312599@nixpkgs.nixlore.dev>
References: <312599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312599#issuecomment-2147005975
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa and libglvnd add about 200Mb to the closure size, but most setups would have those already,

we can always undo this this if others object
