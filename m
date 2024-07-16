From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: 6.6.39 -> 6.6.40
Date: Tue, 16 Jul 2024 20:05:44 +0000
Message-ID: <327698.c2231737738@nixpkgs.nixlore.dev>
In-Reply-To: <327698@nixpkgs.nixlore.dev>
References: <327698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327698#issuecomment-2231737738
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~What is meant with execution checkmark?~

And yes, boots fine for me on a efi pc with vfat and zfs as rootfs (compiled with x86_64_v3)

```
─ uname -a
Linux pointalpha 6.6.40-xanmod1 #1-NixOS SMP PREEMPT_DYNAMIC Sun Dec 11 12:17:33 UTC 2022 x86_64 GNU/Linux
```


edit: nvm, i did get it after thinking twice about the question. Seems that i did forget to click it.
I generally try first to create it on draft (as we have some other pretty active people for xanmod and i try to avoid others doing the same work and then when it has compiled i undraft and generally try to check affecting checkmarks, but true i seem to miss that on the latest prs i did for the kernel)
sorry for missing that and i try to be more attentive on that topic :slightly_smiling_face:
