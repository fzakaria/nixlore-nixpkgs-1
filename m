From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical installer ISOs are not accessible
Date: Mon, 02 Sep 2024 18:08:38 +0000
Message-ID: <339070.c2325165934@nixpkgs.nixlore.dev>
In-Reply-To: <339070@nixpkgs.nixlore.dev>
References: <339070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339070#issuecomment-2325165934
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue here is that we don’t include Orca by default on installed systems. We should fix that too, or the installer will only be usable to create an unusable machine.
