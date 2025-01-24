From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `citrix_workspace` "No value for (enableh264hwacceleration) satisfies all lockdown requirements"
Date: Fri, 24 Jan 2025 18:03:50 +0000
Message-ID: <366751.c2613104968@nixpkgs.nixlore.dev>
In-Reply-To: <366751@nixpkgs.nixlore.dev>
References: <366751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366751#issuecomment-2613104968
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flacks sorry for the dealay.
From my testing, all I ever to be getting is the following: whichever browser i'm using, it seemingly downloads the `.ica` file, that will open the installed Citrix App. (the download sometimes only appears if the remote machine takes a bit longer to boot)
So It does not matter which browser I use.
The error appears also when using chrome.
Just now, I've tried it with citrix `24.08` (nixos-unstable rev `9abb87b552b7f55ac8916b6fc9e5cb486656a2f3`) and it's still happening (so nothing outside of citrix "magically fixed it")
Reverting back to `citrix_workspace_24_05_0` still works flawlessly again (as above)
