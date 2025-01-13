From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.1 -> 1.10.1
Date: Mon, 13 Jan 2025 07:11:08 +0000
Message-ID: <373359.c2586352347@nixpkgs.nixlore.dev>
In-Reply-To: <373359@nixpkgs.nixlore.dev>
References: <373359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373359#issuecomment-2586352347
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @usertam, could you nixfmt this as well?

It will turn
```
cargoTestFlags = [ "--package" "firecracker" "--package" "jailer" ];
```
into
```
cargoTestFlags = [
  "--package"
  "firecracker"
  "--package"
  "jailer"
];
```
which looks kinda off... 😬 Do I still do it?
