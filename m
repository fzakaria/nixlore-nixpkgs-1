From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: add free.fr source mirror
Date: Fri, 24 May 2024 23:18:20 +0000
Message-ID: <314400.c2130504682@nixpkgs.nixlore.dev>
In-Reply-To: <314400@nixpkgs.nixlore.dev>
References: <314400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314400#issuecomment-2130504682
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
miniupnpc-2.2.7.tar.gz> building '/nix/store/43aj1vpdxmwpxjpwi8siry812ggc7zb5-miniupnpc-2.2.7.tar.gz.drv'
miniupnpc-2.2.7.tar.gz> 
miniupnpc-2.2.7.tar.gz> trying https://miniupnp.tuxfamily.org/files/miniupnpc-2.2.7.tar.gz
miniupnpc-2.2.7.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
miniupnpc-2.2.7.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
miniupnpc-2.2.7.tar.gz>   0     0    0     0    0     0      0      0 --:--:--  0:02:15 --:--:--     0
miniupnpc-2.2.7.tar.gz> curl: (28) Failed to connect to miniupnp.tuxfamily.org port 443 after 135291 ms: Couldn't connect to server
miniupnpc-2.2.7.tar.gz> Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
miniupnpc-2.2.7.tar.gz>   0     0    0     0    0     0      0      0 --:--:--  0:02:10 --:--:--     0
miniupnpc-2.2.7.tar.gz> curl: (28) Failed to connect to miniupnp.tuxfamily.org port 443 after 130071 ms: Couldn't connect to server
miniupnpc-2.2.7.tar.gz> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
miniupnpc-2.2.7.tar.gz>   0     0    0     0    0     0      0      0 --:--:--  0:02:09 --:--:--     0
miniupnpc-2.2.7.tar.gz> curl: (28) Failed to connect to miniupnp.tuxfamily.org port 443 after 129069 ms: Couldn't connect to server
miniupnpc-2.2.7.tar.gz> Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
miniupnpc-2.2.7.tar.gz>   0     0    0     0    0     0      0      0 --:--:--  0:02:11 --:--:--     0
miniupnpc-2.2.7.tar.gz> curl: (28) Failed to connect to miniupnp.tuxfamily.org port 443 after 131163 ms: Couldn't connect to server
miniupnpc-2.2.7.tar.gz> 
miniupnpc-2.2.7.tar.gz> trying http://miniupnp.free.fr/files/miniupnpc-2.2.7.tar.gz
miniupnpc-2.2.7.tar.gz>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
miniupnpc-2.2.7.tar.gz>                                  Dload  Upload   Total   Spent    Left  Speed
miniupnpc-2.2.7.tar.gz> 100  101k  100  101k    0     0   181k      0 --:--:-- --:--:-- --:--:--  181k
```
takes 9 minutes, but LGTM
