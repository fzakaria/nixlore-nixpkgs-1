From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cosmic-comp: remove useXWayland option"
Date: Tue, 08 Apr 2025 09:22:30 +0000
Message-ID: <397040.c2785797446@nixpkgs.nixlore.dev>
In-Reply-To: <397040@nixpkgs.nixlore.dev>
References: <397040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397040#issuecomment-2785797446
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe "official" is the wrong word. What I meant was, up until the module, there was no "default way" (provided by nixpkgs) to use the cosmic packages. One can still override the cosmic-greeter module by using any other wayland login manager to start cosmic, but that's not the _default_ or the _intented method_. We had no way of telling users what defaults nixpkgs had chosen. That's what I meant by "official."
