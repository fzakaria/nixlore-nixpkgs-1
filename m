From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-nginx-exporter: 0.11.0 -> 1.0.0
Date: Tue, 19 Dec 2023 19:11:50 +0000
Message-ID: <275112.c1863335176@nixpkgs.nixlore.dev>
In-Reply-To: <275112@nixpkgs.nixlore.dev>
References: <275112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275112#issuecomment-1863335176
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the exporter is failing to start after this update, [according to ofborg logs](https://logs.ofborg.org/?key=nixos/nixpkgs.275112&attempt_id=af1d8247-7412-474b-a605-1ba156a757bd):

```
nginx # [    5.420521] systemd[1]: Started prometheus-nginx-exporter.service.
nginx # [    5.510962] nginx-prometheus-exporter[859]: nginx-prometheus-exporter: error: unexpected true, try --help
nginx # [    5.514209] systemd[1]: prometheus-nginx-exporter.service: Main process exited, code=exited, status=1/FAILURE
nginx # [    5.518304] systemd[1]: prometheus-nginx-exporter.service: Failed with result 'exit-code'.
```
