From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 01 Apr 2025 19:51:32 +0000
Message-ID: <395169.c2770530244@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2770530244
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this [article](https://clarkkromenaker.com/post/library-dynamic-loading-mac/) it says about `@loader_path`:

```
This keyword resolves to the loading object’s path at runtime.
Note I said “loading object” and not “executable.”
This is primarily meant for situations where libraries depend on other libraries.
```

which seems likely to be affected by the security change on *dyld*, as described above.
