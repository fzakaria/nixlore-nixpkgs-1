From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.curl-cffi on `aarch64-darwin`
Date: Sun, 16 Jun 2024 09:38:59 +0000
Message-ID: <320196.c2171347808@nixpkgs.nixlore.dev>
In-Reply-To: <320196@nixpkgs.nixlore.dev>
References: <320196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320196#issuecomment-2171347808
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue, it seems that [yifeikong/curl_cffi removed the v0.7.0 tag](https://github.com/yifeikong/curl_cffi/tags):

```shelsession
$ nix build .#python3Packages.curl-cffi.src -L --rebuild
source> trying https://github.com/yifeikong/curl_cffi/archive/refs/tags/v0.7.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
```
