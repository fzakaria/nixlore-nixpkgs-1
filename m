From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: octavePackages.ltfat (darwin)
Date: Fri, 27 Dec 2024 21:31:09 +0000
Message-ID: <368187.c2564044625@nixpkgs.nixlore.dev>
In-Reply-To: <368187@nixpkgs.nixlore.dev>
References: <368187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368187#issuecomment-2564044625
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to just test a singular package from the shell, you can do:

```bash
octave-cli --eval 'pkg test $pkg-name'
```

So:
```bash
octave-cli --eval 'pkg test ltfat'
```
