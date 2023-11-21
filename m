From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mstpd: 0.0.8 -> 0.1.0
Date: Tue, 21 Nov 2023 21:20:27 +0000
Message-ID: <268655.c1821707415@nixpkgs.nixlore.dev>
In-Reply-To: <268655@nixpkgs.nixlore.dev>
References: <268655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268655#issuecomment-1821707415
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I make a patch that removes all things like this?

That is a great catch! Yes, I think that those should be either removed or replaced with the correct paths using 'substituteAll'. That being said, considering the fact that they are just exporting the bin/sbin directories, personally, I would just remove those.
