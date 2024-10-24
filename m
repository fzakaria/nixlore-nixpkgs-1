From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 12:31:49 +0000
Message-ID: <350909.c2435168092@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2435168092
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another observation: if I use the same `native-image` outside of `nix shell` - it just works. So, this is definitely something about the environment or the sandboxing.
