From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: debugpy halts any build at the check phase
Date: Tue, 16 Jan 2024 18:19:06 +0000
Message-ID: <262000.c1894276255@nixpkgs.nixlore.dev>
In-Reply-To: <262000@nixpkgs.nixlore.dev>
References: <262000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262000#issuecomment-1894276255
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the same problem. Mine is hanging with the following output:
```
$ nix build --print-build-logs --option substitute false 'nixpkgs#python310Packages.debugpy'
...
python3.10-debugpy> rootdir: /build/source
python3.10-debugpy> configfile: pytest.ini
python3.10-debugpy> testpaths: tests
python3.10-debugpy> plugins: timeout-2.2.0, xdist-3.5.0
python3.10-debugpy> 2 workers [1216 items] m
```
