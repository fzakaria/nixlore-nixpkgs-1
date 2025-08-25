From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 25 Aug 2025 18:03:29 +0000
Message-ID: <406725.c3221225375@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3221225375
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- add `machine.shutdown()` after each test
- use plasma6 instead of gnome
- use Tunnelblick v8.0 downloaded from github
- use `f1nd1ngn3m0` as the salt

Testing:
- run automated tests
- successful connection and `curl ipinfo.io` using both openvpn and nordlynx
