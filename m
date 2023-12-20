From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system fails to rebuild with `services.guix.enable = true;`
Date: Wed, 20 Dec 2023 13:58:37 +0000
Message-ID: <275432.c1864522115@nixpkgs.nixlore.dev>
In-Reply-To: <275432@nixpkgs.nixlore.dev>
References: <275432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275432#issuecomment-1864522115
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I'm understanding my shell scripting wrong.

Anyways, I can reproduce the reported issue with a test VM. I'll fix this at #274192. Thank you for reporting!
