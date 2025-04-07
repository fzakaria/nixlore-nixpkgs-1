From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Mon, 07 Apr 2025 12:21:54 +0000
Message-ID: <351678.c2783151304@nixpkgs.nixlore.dev>
In-Reply-To: <351678@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#issuecomment-2783151304
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux run of ofborg is still having trouble with the tests:

```
acme: Guest root shell did not produce any data yet...
acme:   To debug, enter the VM and run 'systemctl status backdoor.service'.
```
this reads like the `acme` VM is having trouble fully starting up? :confused: But it seems that it completed successfully on [grahamc-aarch64-community-3](https://logs.ofborg.org/?attempt_id=722fbc3c-f5d6-4978-9f99-a7c52278d7c1&key=nixos%2Fnixpkgs.351678)?
