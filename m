From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Sat, 22 Feb 2025 19:52:29 +0000
Message-ID: <362637.r2635221416@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#pullrequestreview-2635221416
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are so close... I was about to write that everyting works 100% on x86_64-linux:
- rstudio and rserver
- Visual mode
- Using the BLAS from the nix store
 but then I saw this in the terminal of rserver:
 
![image](https://github.com/user-attachments/assets/7a8da01b-5935-4059-b18d-a521560d080a)

It renders the terminal unusable, but it may be just my weird fonts or something. Can somebody double check this?
