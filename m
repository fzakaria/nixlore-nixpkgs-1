From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Fri, 22 Nov 2024 07:00:12 +0000
Message-ID: <339050.c2493006132@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2493006132
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed setting mode:
```
logrotate[95193]: creating new /var/.../..._access.log mode = 0640 uid = ... gid = ...
logrotate[95193]: error: error setting mode of /var/.../..._access.log: Operation not permitted
```
