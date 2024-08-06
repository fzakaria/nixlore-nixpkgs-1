From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.7
Date: Tue, 06 Aug 2024 05:50:16 +0000
Message-ID: <311178.c2270437198@nixpkgs.nixlore.dev>
In-Reply-To: <311178@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178#issuecomment-2270437198
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311178` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cppman
- cppman.dist
```
cppman> * Building wheel...
cppman> Traceback (most recent call last):
cppman>   File "/build/tmp0puq2ovb.py", line 1, in <module>
cppman>     from distutils.util import byte_compile
cppman> ModuleNotFoundError: No module named 'distutils'
```
