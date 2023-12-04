From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden [Linux] app showing black screen after OS update : Removing the app data directory seemed to resolve
Date: Mon, 04 Dec 2023 12:14:15 +0000
Message-ID: <271722.c1838513298@nixpkgs.nixlore.dev>
In-Reply-To: <271722@nixpkgs.nixlore.dev>
References: <271722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271722#issuecomment-1838513298
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * As far as I can tell, this is an upstream problem not related to our packaging, see [[Linux] app showing black screen with cursor blinking on dark theme after OS update bitwarden/clients#6818](https://github.com/bitwarden/clients/issues/6818) and try [this workaround](https://github.com/bitwarden/clients/issues/6818#issuecomment-1832051407)

Thank you.  This worked for me:
```
mv ~/.config/Bitwarden ~/.config/Bitwarden_broke
```

In the meantime I reverted to the bitwarden-cli 
```
$ bw
```
