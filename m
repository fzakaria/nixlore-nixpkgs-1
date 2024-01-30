From: "Dekker1" <Dekker1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: 2.5.5 -> 2.8.2
Date: Tue, 30 Jan 2024 12:55:59 +0000
Message-ID: <284990.c1916787086@nixpkgs.nixlore.dev>
In-Reply-To: <284990@nixpkgs.nixlore.dev>
References: <284990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284990#issuecomment-1916787086
X-GitHub-Login: Dekker1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the quick suggestions. I've just pushed the final change to also move the App on MacOS in post-install.

I've tested the build using 
```
NIX_PATH=nixpkgs="`pwd`" nix-shell -p minizincide
```

which succeeds on my MacOS M1 machine. I'm not sure whether I could test on other machines, but let me know how to proceed.

Thank you for all the feedback!
