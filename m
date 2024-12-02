From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.k3b
Date: Mon, 02 Dec 2024 14:50:26 +0000
Message-ID: <348919.c2511748210@nixpkgs.nixlore.dev>
In-Reply-To: <348919@nixpkgs.nixlore.dev>
References: <348919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348919#issuecomment-2511748210
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is fixed by the linked PR. In the meantime you can use kdePackages.k3b

FYI, this doesn't seem to be possible with `programs.k3b.enable` use, as there's no corresponding `.package` option.
