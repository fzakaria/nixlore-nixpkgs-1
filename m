From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] sddm hangs on boot with message `Started session c1 of User sddm`
Date: Wed, 05 Mar 2025 11:01:52 +0000
Message-ID: <385679.c2700583532@nixpkgs.nixlore.dev>
In-Reply-To: <385679@nixpkgs.nixlore.dev>
References: <385679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385679#issuecomment-2700583532
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on kernel `6.12.16`, the breaking change was introduced somewhere between 0196c01 and 5135c59:

```
25.05.20250226.5135c59 6.12.16 - broken
25.05.20250224.0196c01 6.12.16 - works
```
