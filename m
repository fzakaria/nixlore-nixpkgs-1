From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 6.0.15 -> 7.0.2
Date: Sat, 16 Mar 2024 18:05:55 +0000
Message-ID: <296344.c2002069082@nixpkgs.nixlore.dev>
In-Reply-To: <296344@nixpkgs.nixlore.dev>
References: <296344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296344#issuecomment-2002069082
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR duplicates https://github.com/NixOS/nixpkgs/pull/295747; aside from that, thanks for taking  the time to submit the update!

If you take a look at the referenced PR, you will notice one difference between the two: you would also need to update the ` x86_64-darwin` hash. It's an unfortunate reality that if you leave the hash alone like that instead of getting an error you will just keep getting the previous version of the source-code.
