From: "TheMenko" <TheMenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop white screen
Date: Thu, 26 Oct 2023 14:39:38 +0000
Message-ID: <263603.c1781265853@nixpkgs.nixlore.dev>
In-Reply-To: <263603@nixpkgs.nixlore.dev>
References: <263603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263603#issuecomment-1781265853
X-GitHub-Login: TheMenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vencorddesktop command doesn't output any logs. When doing update from the gui, it doesn't show anything.
Only time it shows something is when i try updating from tray icon. The output is the following:
```console
(node:12186) UnhandledPromiseRejectionWarning: Error: EROFS: read-only file system, open '/nix/store/5y3h89c7fsm1aphxj69jhr6cgj7ayh6a-vencord-1.5.7/vencordDesktopMain.js'
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:12186) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
```
