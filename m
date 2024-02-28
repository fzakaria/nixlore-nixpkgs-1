From: "etrigan63" <etrigan63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lensfun applications are missing
Date: Wed, 28 Feb 2024 21:01:06 +0000
Message-ID: <291860.c1969909757@nixpkgs.nixlore.dev>
In-Reply-To: <291860@nixpkgs.nixlore.dev>
References: <291860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291860#issuecomment-1969909757
X-GitHub-Login: etrigan63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A kind soul in the Matrix chat room gave me some guidance.
```
❯ ./lensfun-update-data 
Traceback (most recent call last):
  File "/nix/store/imghgyjbf7my6qiih7izzahmf8227xr7-lensfun-0.3.3/bin/./lensfun-update-data", line 46, in <module>
    import lensfun
ModuleNotFoundError: No module named 'lensfun'
```
