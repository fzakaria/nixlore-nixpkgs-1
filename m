From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatus: 5.19.0 -> 5.23.2
Date: Wed, 30 Jul 2025 09:22:26 +0000
Message-ID: <412797.c3135498349@nixpkgs.nixlore.dev>
In-Reply-To: <412797@nixpkgs.nixlore.dev>
References: <412797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412797#issuecomment-3135498349
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 2, in <module>
!!!     machine.succeed("curl -s http://localhost:8080/metrics | grep go_info")
!!! 
!!! RequestedAssertionFailed: command `curl -s http://localhost:8080/metrics | grep go_info` failed (exit code 1)
```
nixos tests are failing @undefined-moe
