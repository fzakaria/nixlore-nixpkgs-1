From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: use absolute library install names on Darwin
Date: Thu, 07 Nov 2024 08:03:01 +0000
Message-ID: <354125.c2461563190@nixpkgs.nixlore.dev>
In-Reply-To: <354125@nixpkgs.nixlore.dev>
References: <354125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354125#issuecomment-2461563190
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[emily@aarch64:~]$ nix run github:NixOS/nixpkgs/pull/354125/merge#python3                                                                                        
Python 3.12.7 (main, Oct  1 2024, 02:05:46) [GCC 13.3.0] on linux                                                                                                
Type "help", "copyright", "credits" or "license" for more information.                                                                                           
>>> import _decimal                                                                                                                                              
>>> _decimal.Decimal(123) * _decimal.Decimal(456)                                                                                                                
Decimal('56088')
```

Merging to avoid missing the last 24.11 cycle.
