From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord with Vencord not working/ app is damaged
Date: Thu, 14 Nov 2024 22:04:30 +0000
Message-ID: <355950.c2477498515@nixpkgs.nixlore.dev>
In-Reply-To: <355950@nixpkgs.nixlore.dev>
References: <355950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355950#issuecomment-2477498515
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So ive tried it now and it doesnt seem to work for me. The issue is probably that i cant open discord again from the terminal after i hit "open anyway" in settings, i have to open it with the open button and then it will update

In that case, you can first open it via System Settings, and when you are prompted again for the password in Discord to update, just cancel it, close Discord, and then launch it from Terminal.

It should start with:

```console
[Nix] Disabling updates already done
[Vencord] Starting up...
[Vencord] Loading original Discord app.asar
...
```

I think the crash is related to discord updates, breaking some of Vencord's regex, it should be fix in v1.10.7
