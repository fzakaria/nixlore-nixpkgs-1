From: "Matko802" <Matko802@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Sat, 18 Jul 2026 09:15:17 +0000
Message-ID: <344911.c5010718839@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-5010718839
X-GitHub-Login: Matko802
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found a workaround:
> 
> Go through the login process until you get the `x-github-desktop-dev-auth://oauth?...` link Take code and state from that Open dev console in github desktop (Ctrl+Shift+I) Replace code and state then run
> 
> require('electron').ipcRenderer.emit('url-action', {}, {
>   name: 'oauth',
>   code: 'hexcodehere',
>   state: 'hex-uuid-state-here',
> })

instructions unclear what code state? where in the console? what code to replace?
