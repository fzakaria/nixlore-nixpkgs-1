From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Sat, 21 Jun 2025 12:49:30 +0000
Message-ID: <418473.c2993564465@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-2993564465
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: CompositorBridgeChild receives IPC close with reason=AbnormalShutdown (t=22.55) Exiting due to channel error.
> Exiting due to channel error.
> Exiting due to channel error.
> Exiting due to channel error.
> Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: CompositorBridgeChild receives IPC close with reason=AbnormalShutdown (t=23.3745) Exiting due to channel error.
> Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: CompositorBridgeChild receives IPC close with reason=AbnormalShutdown (t=23.6312) zsh: segmentation fault (core dumped)  floorp

Sounds like a hardware/driver problem and unrelated to Floorp, at first hunch.

> It also seems to happen without any extensions in safe mode, as well as when loading git hub some times but not as frequently.

This also kind of confirms that theory a bit more.

You don't provide any information about your system.
- What GPU are you using?
- Free/proprietary drivers? 
- Does the same happen with vanilla Firefox?
