From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: timeout in python312Packages.eventlet (0.37.0)
Date: Tue, 19 Nov 2024 09:40:24 +0000
Message-ID: <356996.c2485181370@nixpkgs.nixlore.dev>
In-Reply-To: <356996@nixpkgs.nixlore.dev>
References: <356996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356996#issuecomment-2485181370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce that locally or on hydra but the test seems to depend on the load of the machine. Can you see if fixes your problem when you ignore it?
