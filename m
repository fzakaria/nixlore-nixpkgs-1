From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werkzeug: mark broken (download is 404)
Date: Wed, 03 Jan 2024 00:24:26 +0000
Message-ID: <272194.c1874717772@nixpkgs.nixlore.dev>
In-Reply-To: <272194@nixpkgs.nixlore.dev>
References: <272194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272194#issuecomment-1874717772
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -A python3.pkgs.werkzeug.src --check
checking outputs of '/nix/store/sdz2i2w3s6n0129vnh8ilb6za42jsbaa-werkzeug-2.3.7.tar.gz.drv'...

trying https://files.pythonhosted.org/packages/source/w/werkzeug/werkzeug-2.3.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  800k  100  800k    0     0  3963k      0 --:--:-- --:--:-- --:--:-- 3963k
/nix/store/ikgygq8aalbjzyd4cg98i0ikgrq2xily-werkzeug-2.3.7.tar.gz
```
