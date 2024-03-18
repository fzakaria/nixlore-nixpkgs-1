From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [solved] Unable to mount partition with specific UID since 6.8
Date: Mon, 18 Mar 2024 09:55:33 +0000
Message-ID: <296851.c2003391595@nixpkgs.nixlore.dev>
In-Reply-To: <296851@nixpkgs.nixlore.dev>
References: <296851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296851#issuecomment-2003391595
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on linux 6.7 and passing the `uid=1000` option to a btrfs mount command gives me

```
mount: /mnt: wrong fs type, bad option, bad superblock on /dev/loop0, missing codepage or helper program, or other error.
       dmesg(1) may have more information after failed mount system call.
```

That option isn't supported by btrfs and I'm surprised you didn't get this error before. The error you're getting now is expected behavior.
