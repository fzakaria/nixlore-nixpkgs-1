From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Wed, 20 Nov 2024 00:02:51 +0000
Message-ID: <347350.c2487012394@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2487012394
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bvngee 
> Quick note also that bitwarden-desktop supports installing native messaging host files for [multiple browsers](https://github.com/bitwarden/clients/blob/c6169432bb1c157a6ca67ed3c8d40406c0d4bc73/apps/desktop/src/main/native-messaging.main.ts#L183-L210), some of which afaict don't have the equivalent nativeMessagingHosts support in nixpkgs. So it may be worth keeping support for both methods.

The problem with this though is that it doesn't support all browsers either. For example, I use librewolf, which doesn't make a `~/.mozilla` folder. This means I have to trick bitwarden into thinking I have firefox and make the folder manually.
