From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 02:37:33 +0000
Message-ID: <350069.c2505149671@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505149671
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, cancelled usually means that you pressed ctrl-c on the terminal while it was building. Onnxruntime and opencv take sooooo long to build, I recommend setting up substituters if you don't have some already, I get a lot of cache hits in `nix-community.cachix.org`
