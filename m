From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] podman-desktop: 0.12.0 -> 1.13.2
Date: Tue, 15 Oct 2024 23:41:33 +0000
Message-ID: <343648.c2415349399@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648#issuecomment-2415349399
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently failing locally with

```
cp: cannot stat '/nix/store/8kfqm2hacl3s6zydjayw3lhk6p9gcx7v-electron-unwrapped-32.1.2/libexec/electron/Electron.app': No such file or directory
```

 I will need to attend to this, though I still don't understand why DNS fails in ofborg. When I have a linux fix, we'll see if ofborg is any happier then.
