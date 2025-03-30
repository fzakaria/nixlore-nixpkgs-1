From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fim: fix cross / strictDeps build
Date: Sun, 30 Mar 2025 07:13:44 +0000
Message-ID: <370553.c2764423776@nixpkgs.nixlore.dev>
In-Reply-To: <370553@nixpkgs.nixlore.dev>
References: <370553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370553#issuecomment-2764423776
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, cross is building without ascii art support:
```
configure: Enabling aalib driver.
checking for aalib-config... no
configure: WARNING: ***  no aalib-config ? ***
```
can likely be fixed the same way png was fixed.

other than that i think it's correct.
