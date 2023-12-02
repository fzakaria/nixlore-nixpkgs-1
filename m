From: "Nexushunter" <Nexushunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter local development issues
Date: Sat, 02 Dec 2023 19:17:01 +0000
Message-ID: <271042.c1837232645@nixpkgs.nixlore.dev>
In-Reply-To: <271042@nixpkgs.nixlore.dev>
References: <271042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271042#issuecomment-1837232645
X-GitHub-Login: Nexushunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately that didn't work. I set just the `flutter` package to be apart of the system packages (instead of `flutter-unwrapped` and `flutter doctor` complained about the missing dependencies for the linux toolchain:
- cmake
- ninja
- pkg-config
- clang++

Once I installed those packages flutter doctor throws a complaint about missing `gtk3`. I've added that to the system packages ( `pkgs.gtk3` also and it still isn't resolved (unlike the others mentioned above).

Any thoughts here?
