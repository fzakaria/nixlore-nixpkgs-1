From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog rootPasswordSha2 never works, no login possible
Date: Sat, 24 Aug 2024 20:06:28 +0000
Message-ID: <336972.c2308523054@nixpkgs.nixlore.dev>
In-Reply-To: <336972@nixpkgs.nixlore.dev>
References: <336972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336972#issuecomment-2308523054
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @TonyBostonTB!

Unfortunately, the current module implementation only supports passing secrets as strings (which results in them being written to the Nix store).
Support for defining Graylog secrets using a file-based approach is on my to-do list, but I have been unable to address it due to other commitments.
You are welcome to open an PR with which I'll help you as much as I can.
Otherwise, I hope I manage to spend some time on this :soon:.
