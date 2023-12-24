From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Sun, 24 Dec 2023 01:55:25 +0000
Message-ID: <275638.c1868412504@nixpkgs.nixlore.dev>
In-Reply-To: <275638@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#issuecomment-1868412504
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I don't really understand the error nor can I reproduce it. It build fine on my machine (though it takes for ever on a notebook).
> 
> One thing I noticed is, the generated `result` when building with `nix-build -A orca-slicer` points to ` result -> /nix/store/jq6mrspa61ksb6b2g9v7jz46qlixrv36-bambu-studio-bar-01.08.01.57` not sure if that is a problem but it has still `bambu-slicer` in it's name

I wont be by a machine to have a closer look for a few weeks, perhaps someone else might be able to help (try asking on matrix if nobody else checks in here)? One other note is that you should add yourself as a maintainer. 🙂
