From: "Rafostar" <Rafostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pip-on-top` GNOME extension doesn't work
Date: Fri, 01 Nov 2024 21:18:07 +0000
Message-ID: <352920.c2452604201@nixpkgs.nixlore.dev>
In-Reply-To: <352920@nixpkgs.nixlore.dev>
References: <352920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352920#issuecomment-2452604201
X-GitHub-Login: Rafostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Switching Workspaces alone or Changing Windows won't turn on the Picture-in-Picture mode (..) the browser should be automatically turn on and continue to show you the playing video in a pop-up window

The extension is not for turning on PiP automatically, nor for making normal browser tabs PiP windows. The sole purpose of the extension is to keep **PiP** windows **on top** and (optionally) on all workspaces. This was needed for Wayland session, cause unlike Xorg, it does not have such protocol implemented to do so. You still have to click the PiP button in browser.
