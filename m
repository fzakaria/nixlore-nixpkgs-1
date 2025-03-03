From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] incus: 6.9.0 -> 6.10.1, ui: 0.14.7 -> 0.15.0
Date: Mon, 03 Mar 2025 23:16:43 +0000
Message-ID: <386395.c2695784047@nixpkgs.nixlore.dev>
In-Reply-To: <386395@nixpkgs.nixlore.dev>
References: <386395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386395#issuecomment-2695784047
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most helpful thing is the running of the test suite `nixosTests.incus` as it exercises a lot of what Incus relies on. I appreciate the eyes on the code, to catch any errors I make, but code review alone isn't enough for the complexity of the Incus stack in my opinion. Especially with ofborg being unreliable, it's even more important to run the tests.

In this case, if someone had merged, it looks like VMs could have been completely broken. The VM tests are really only available on x86, which I had missed when I ran them on my work darwin machine.
