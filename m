From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtwebengine-6.8.0 fails to build.
Date: Sun, 24 Nov 2024 01:08:51 +0000
Message-ID: <353924.c2495729996@nixpkgs.nixlore.dev>
In-Reply-To: <353924@nixpkgs.nixlore.dev>
References: <353924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353924#issuecomment-2495729996
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintaners did not get the ping because of a markdown syntax error:

```
ninja: build stopped: subcommand failed.```
```

should be:

````
ninja: build stopped: subcommand failed.
```
````

@victorhooi Can you please edit the OP?

The latest build on Hydra nixpkgs thunk

❌ https://hydra.nixos.org/job/nixpkgs/trunk/qt5.qtwebengine.aarch64-darwin
❌ https://hydra.nixos.org/job/nixpkgs/trunk/qt5.qtwebengine.x86_64-darwin
❌ https://hydra.nixos.org/job/nixpkgs/trunk/qt6.qtwebengine.aarch64-darwin
❌ https://hydra.nixos.org/job/nixpkgs/trunk/qt6.qtwebengine.x86_64-darwin
