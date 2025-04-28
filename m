From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: 5.5.9 -> 5.5.10
Date: Mon, 28 Apr 2025 13:16:44 +0000
Message-ID: <385002.c2835211836@nixpkgs.nixlore.dev>
In-Reply-To: <385002@nixpkgs.nixlore.dev>
References: <385002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385002#issuecomment-2835211836
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long wait, didn't have time to properly look at this in the past month.

Building this from source has proven to be... "interesting", given the lack of building steps and info from upstream 😓 

![image](https://github.com/user-attachments/assets/31ab68fc-88cd-4991-bcad-a9b6949b7cd5)

I've tested this on `x86-64-linux`, and the app runs fine - the .so that seems to be missing are correctly loaded. Adding the execute bit to the libraries yields the same output, so I'm not entirely sure it's needed (?)

![image](https://github.com/user-attachments/assets/abffc97e-228e-4519-8b18-d4fbd4004799)

I think this is good to go, unless I missed anything or there are other points that need clarification.

Thank for your patience! 🙏🏻
