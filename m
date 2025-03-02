From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Sun, 02 Mar 2025 00:26:28 +0000
Message-ID: <385679.c2692486654@nixpkgs.nixlore.dev>
In-Reply-To: <385679@nixpkgs.nixlore.dev>
References: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679#issuecomment-2692486654
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, maybe it is a separate issue to the other, or for some reason having kmscon makes this issue drop into a shell? Testing soon on another machine I would rather test it on. I was able to recreate the issue with kmscon with an update to the flake.lock now.
