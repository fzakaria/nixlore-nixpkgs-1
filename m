From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_taskwarrior_2.6.2_=E2=86=92_3.0.0?=
Date: Mon, 08 Apr 2024 12:30:21 +0000
Message-ID: <300679.c2042623655@nixpkgs.nixlore.dev>
In-Reply-To: <300679@nixpkgs.nixlore.dev>
References: <300679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300679#issuecomment-2042623655
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mlaradji,
Thanks for your feedback, and sorry for the late response.
a) I agree it's a good idea to split the two versions into separate packages.
b) That derivation looks good; I haven't the time to test it, but I'll probably get to that today. I saw that TaskWarrior added corrosion as a submodule, so that diff goes away, which is good.

If you want to go ahead and post a PR for both `taskwarrior3` and the sync server, I think that's fine. I'll review the derivation and make sure it works.

Thanks again.
