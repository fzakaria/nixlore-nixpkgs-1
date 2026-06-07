From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:27:29 +0000
Message-ID: <521762.r4445029346@nixpkgs.nixlore.dev>
In-Reply-To: <521762@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#pullrequestreview-4445029346
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607122729.gMR9yI0HaQqkyqGekhleFihWYrsTZys_Ub_DPeJMrY4@z>

Changes requested.

Doesn't build on `x86_64-linux`
```
[ 97%] Linking CXX static library ../../bin/libgodot-cpp.linux.template_release.x86_64.a
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ar: invalid option -- 'e'
```
