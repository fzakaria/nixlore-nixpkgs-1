From: "chmanie" <chmanie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Vesktop
Date: Wed, 13 Mar 2024 06:32:23 +0000
Message-ID: <293083.c1993662062@nixpkgs.nixlore.dev>
In-Reply-To: <293083@nixpkgs.nixlore.dev>
References: <293083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293083#issuecomment-1993662062
X-GitHub-Login: chmanie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly the `unstable` version is super sluggish for me due to mismatching mesa bindings:

```
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')

Warning: vkCreateInstance: Found no drivers!
Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
```

Is there any way to get around this or do I have to wait until this is fixed for good (or 24.05)?
