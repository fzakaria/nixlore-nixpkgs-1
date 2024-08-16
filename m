From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.python3 (only >= 3.12)
Date: Fri, 16 Aug 2024 12:19:44 +0000
Message-ID: <325302.c2293408702@nixpkgs.nixlore.dev>
In-Reply-To: <325302@nixpkgs.nixlore.dev>
References: <325302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325302#issuecomment-2293408702
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Ran into the same issue, got a helpful comment from ghpzin:)

> 19:22:16 \<ghpzin> Saw it a while ago:
  [link to this issue]
  There was close to 0 info anywhere about whether it builds on non-nix at all, but iirc there was:
  https://discuss.python.org/t/static-python-build-errors/45919
  with similar error, which suggest that most likely static python 3.12 just does not build anywhere at all without some additional hacks.
  Iirc there was also something very weird with logs it failed on. Because they were present on pkgsStatic.python311 too, but it was just moving past all of them and finished build.
