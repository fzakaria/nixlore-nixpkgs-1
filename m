From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.16 -> 0.14.4
Date: Thu, 28 Nov 2024 20:40:55 +0000
Message-ID: <355366.c2506738511@nixpkgs.nixlore.dev>
In-Reply-To: <355366@nixpkgs.nixlore.dev>
References: <355366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355366#issuecomment-2506738511
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like after trying to run the main program, it fails with the following error:

```
thread 'main' panicked at crates/gitbutler-tauri/src/main.rs:262:18:
Failed to build tauri app: PluginInitialization("updater", "Error deserializing 'plugins.updater' within your Tauri configuration: invalid type: null, expected struct Config")
```

I guess removing the updater configuration breaks parsing it at runtime :/
