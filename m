From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sat, 03 Aug 2024 16:04:49 +0000
Message-ID: <331491.c2266896703@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2266896703
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added multiple outputs, thought i believe we should include everything by default, doc and examples, I added the outputsToInstall to be the outputs by default to not degrade user exprerience, correct me if im wrong. Everything works on my machine.
d-brasher could you enlighten me why when we install it we put docs in $out and not in doc but examples in $examples.
I added keyword for more clarity in the desktop item.
