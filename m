From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Sun, 01 Sep 2024 21:07:03 +0000
Message-ID: <338842.r2274485638@nixpkgs.nixlore.dev>
In-Reply-To: <338842@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#pullrequestreview-2274485638
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after the fixes below, it seems to fail with a couple of errors:

```
2024/09/01 17:06:13 ERROR mkdir /data: permission denied
2024/09/01 17:06:13 ERROR open /data/WatchYourLAN/config_v2.yaml: no such file or directory
2024/09/01 17:06:13 ERROR open /data/WatchYourLAN/config_v2.yaml: no such file or directory
```

and

```
2024/09/01 17:06:13 INFO Log level=INFO
2024/09/01 17:06:13 INFO Using DB type=sqlite
2024/09/01 17:06:13 ERROR unable to open database file: out of memory (14)
```
