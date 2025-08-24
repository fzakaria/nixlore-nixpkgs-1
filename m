From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdris2-rs: init at 1.0.2
Date: Sun, 24 Aug 2025 06:28:24 +0000
Message-ID: <425185.c3217866815@nixpkgs.nixlore.dev>
In-Reply-To: <425185@nixpkgs.nixlore.dev>
References: <425185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425185#issuecomment-3217866815
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, I even rebased against the latest master, and it still fails to download https://github.com/szclsya/mpdris2-rs/archive/refs/tags/1.0.2.tar.gz:
```
source> trying https://github.com/szclsya/mpdris2-rs/archive/refs/tags/1.0.2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
```
