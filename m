From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.lexilang: init at 1.0.1, python311Packages.libretranslate: 1.5.2 -> 1.5.5
Date: Mon, 22 Jan 2024 09:00:42 +0000
Message-ID: <282824.c1903532957@nixpkgs.nixlore.dev>
In-Reply-To: <282824@nixpkgs.nixlore.dev>
References: <282824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282824#issuecomment-1903532957
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Translation works, but language detection is broken, logs:
```
% /nix/store/6r3kq4bja9ihyr09kbrf0zllfm3n1rn8-python3.11-libretranslate-1.5.5/bin/libretranslate --host 0.0.0.0 
Running on http://0.0.0.0:5000
WARNING:waitress.queue:Task queue depth is 1
WARNING:waitress.queue:Task queue depth is 2
WARNING:waitress.queue:Task queue depth is 2
WARNING:waitress.queue:Task queue depth is 1
Compiling database...
[Errno 2] No such file or directory: '/nix/store/wwknzccd07xfxjv03c59xfv5x8z45sqi-python3.11-lexilang-1.0.1/lib/python3.11/site-packages/dictionaries/afrikaans.txt'
```
