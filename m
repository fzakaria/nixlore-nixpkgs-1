From: "grosheth" <grosheth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Fri, 30 May 2025 19:16:05 +0000
Message-ID: <404903.c2923274380@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#issuecomment-2923274380
X-GitHub-Login: grosheth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @normalcea, thanks for taking the time to review!

Okay just to make sure I understand correctly before I go back to the code,

1. The tests in the Go program aren't great. They should be rewritten so the package can go in Nixpkgs?
2. This confuses me a bit "The upstream build system should be modified so that custom build and install phases aren't required to be set.". Does this mean the nix package should not build the Go app?
3. Great I will remove the "with lib" from meta.
4. Oh yeah this makes sense, I'll adjust the README when I go back to the code.

For the record, I am a noob in Go and Nix and I want to understand the Nix ecosystem better so don't hesitate if you have more feedback or tips!
