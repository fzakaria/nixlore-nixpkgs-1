From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 19:54:46 +0000
Message-ID: <317861.c2155462556@nixpkgs.nixlore.dev>
In-Reply-To: <317861@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#issuecomment-2155462556
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like you uncritically deleted the text

Didn't realize that was selected when I deleted the text you mentioned to delete. I readded it. The build I was running before the one calling `zig build langref` finally finished with no failure.

> Frankly, this is sloppy work. I think this pull request should be reviewed carefully before being merged.

Sorry, it is hard to test this on NixOS on Apple Silicon so I have to push and then build remotely. I also wasn't aware of the changes with the documentation generation which frankly was the most difficult part of this. It is also harder to rebuild when the build times are an hour long, used to be 10 minutes on the same system I used for testing zig 0.12.
