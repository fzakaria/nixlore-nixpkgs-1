From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canExecute from aarch64-darwin should be true for x86_64-darwin
Date: Fri, 27 Dec 2024 23:42:31 +0000
Message-ID: <365772.c2564094908@nixpkgs.nixlore.dev>
In-Reply-To: <365772@nixpkgs.nixlore.dev>
References: <365772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365772#issuecomment-2564094908
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC @reckenrode wanted to try making Rosetta 2 fit into the `emulator` framework instead. I’m not sure what the reason is for not just setting `canExecute` – maybe to handle universal binaries properly, or to not make things weird when Rosetta 2 isn’t installed?
