From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 07:49:47 +0000
Message-ID: <302688.r1996094570@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#pullrequestreview-1996094570
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Glad to see this! I have made a similar change for my own machines, and glad to see a reduced out-the-box attack surface for all!

I left a comment re this being a breaking change (that could break remote access), and a few smaller suggestions/questions.

Also, any thoughts on whether to disable `withPAM` by default? That's something that users would have to opt into anyway, right?
