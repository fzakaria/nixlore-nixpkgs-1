From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 22:00:27 +0000
Message-ID: <395287.c2770781943@nixpkgs.nixlore.dev>
In-Reply-To: <395287@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#issuecomment-2770781943
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it normal for `pyinstaller` directory to be present in the derivation output?

That does look weird. Thanks for spotting it. 

It's my first time setting up rust-within-python (normally I work on Python packages) and I appreciate your help. 

Now I have to figure how the heck to sort this one out.
