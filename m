From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Sun, 03 Dec 2023 15:35:28 +0000
Message-ID: <269358.c1837518298@nixpkgs.nixlore.dev>
In-Reply-To: <269358@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#issuecomment-1837518298
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also wonder how come many dependencies I noticed needed when I first wanted to add these packages in #195144 weren't required.

I only attempt to build with the minimal requirements base from `setup.py`. If there's any specific dependencies I might have missed, you are very welcome to suggest.

> Due to all of that, I'd remove linien-server from this PR in the meantime.

I will remove it for now if this is the case.

> Additionally, the v1.0.0 update is supposed to be important. Please make sure that at least `linien-gui` v1.0.0 works with a real redpitaya running a linien-server v1.0.0.

Unfortunately, I don't have red pitaya to test this. I can only test on the host platform if I can start the gui. If you have the hardware, you are welcome to test it and suggest changes.
