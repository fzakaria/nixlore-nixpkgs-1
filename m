From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rambox is crashing on start
Date: Mon, 23 Oct 2023 09:10:39 +0000
Message-ID: <261988.c1774754615@nixpkgs.nixlore.dev>
In-Reply-To: <261988@nixpkgs.nixlore.dev>
References: <261988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261988#issuecomment-1774754615
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nazarewk have you seen the behavior, too? I run into in on the unstable channel while the 23.05. channel is still working fine .. apart from the fact that version 2.1.5 in the 23.05. channel is not supported anymore.

This is the error message I get:

```
$ rambox
Widevine Content Decryption Module v4.10.2710.0 is ready to be used!
Error Command failed: ps awwxo pid,comm
*** stack smashing detected ***: terminated
```
