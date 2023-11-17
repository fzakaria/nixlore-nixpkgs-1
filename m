From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bngblaster: init at 0.8.28
Date: Fri, 17 Nov 2023 23:12:21 +0000
Message-ID: <268174.c1817235136@nixpkgs.nixlore.dev>
In-Reply-To: <268174@nixpkgs.nixlore.dev>
References: <268174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268174#issuecomment-1817235136
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268174` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bngblaster

  1 package built:

- libdict
```
       > CMake Error at CMakeLists.txt:10 (message):
       >   Host Darwin is not supported!
```
