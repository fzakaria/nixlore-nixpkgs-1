From: "mymindstorm" <mymindstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ccstudio
Date: Sun, 12 Jan 2025 05:08:19 +0000
Message-ID: <363998.c2585589979@nixpkgs.nixlore.dev>
In-Reply-To: <363998@nixpkgs.nixlore.dev>
References: <363998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363998#issuecomment-2585589979
X-GitHub-Login: mymindstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to run, but it exits with SIGTRAP immediately. 

```
$ ccstudio
Configuration directory URI: 'file:///home/mymindstorm/.config/Texas%20Instruments/CCS/opt/2/theia'
Configuring to accept webviews on '^.+\.webview\..+$' hostname.
CCSGuiComposerBackendContribution loaded...
CCSBackendApplicationContribution loaded...
CCSPluginHttpBackendImpl loaded...
fish: Job 1, 'ccstudio' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

package.nix file: 

https://gist.github.com/mymindstorm/0a47f1a9ea93e83ae205263a1a191e05
