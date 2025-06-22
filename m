From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Sun, 22 Jun 2025 21:09:27 +0000
Message-ID: <418473.c2994452361@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-2994452361
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if related, but I'm getting crashes (easily reproducible on YouTube) on Firefox ESR (wrapped with schizofox) + GNOME Wayland/X11 + RX7800XT

same thing in a VM without GPU acceleration.

```
ExceptionHandler::GenerateDump attempting to generate:/home/nat/.mozilla/firefox/schizo.default/minidumps/275ddf1f-12e6-75e4-0fc2-311d5a8be90b.dmp
ExceptionHandler::GenerateDump cloned child 171219
ExceptionHandler::SendContinueSignalToChild sent continue signal to child
ExceptionHandler::WaitForContinueSignal waiting for continue signal...
ExceptionHandler::GenerateDump minidump generation succeeded
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
```

>Could this be an upstream problem? Anyone who reported a failure here on nix able to reproduce on AUR/flathub/vicuna?

Firefox ESR from 25.05 branch doesn't crash and that's my workaround for now.
