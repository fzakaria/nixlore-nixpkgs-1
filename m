From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heliocron: init at 0.8.1
Date: Mon, 02 Sep 2024 07:04:44 +0000
Message-ID: <338936.c2323967975@nixpkgs.nixlore.dev>
In-Reply-To: <338936@nixpkgs.nixlore.dev>
References: <338936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338936#issuecomment-2323967975
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd love to try and build it for aarch64-linux, but I'm not sure how to do so (and test the result) on an x86_64-linux machine. According to the heliocron README, aarch64 support should be good.

i use binfmt on x86 to build and run aarch64-linux

https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=boot.binfmt.emulatedSystems


from CI you can see that heliocron builds fine on aarch64-linux 
![image](https://github.com/user-attachments/assets/fb57ab03-b37a-411f-9dcd-1cc669e6b5f4)
