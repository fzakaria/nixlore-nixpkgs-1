From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: work with firefox.nativeMessagingHosts
Date: Wed, 20 Nov 2024 02:19:41 +0000
Message-ID: <347350.c2487186944@nixpkgs.nixlore.dev>
In-Reply-To: <347350@nixpkgs.nixlore.dev>
References: <347350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347350#issuecomment-2487186944
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with this though is that it doesn't support all browsers either. For example, I use librewolf, which doesn't make a `~/.mozilla` folder. This means I have to trick bitwarden into thinking I have firefox and make the folder manually.

Isn't the librewolf thing [intended/known](https://librewolf.net/docs/faq/#how-do-i-get-native-messaging-to-work)? I think either way you'd still have to `ln -s` at the minimum
