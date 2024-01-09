From: "asmir-abdulahovic" <asmir-abdulahovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Tue, 09 Jan 2024 23:24:41 +0000
Message-ID: <272342.c1883953620@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-1883953620
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Than please try to run it with steam-run, maybe extractor is missing something too.
Also please try my package linked above. It's a closed source app so we are verry limited...

Edit:
Now I see you are using aarch64, I'm not sure if Cube will support that even though it's java.
Please check what kind of binary do you get in ~/.stm32cubemx/.../Chromium
