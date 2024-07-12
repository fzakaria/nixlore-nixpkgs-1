From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.warn: Use or behave like builtins.warn
Date: Fri, 12 Jul 2024 09:25:29 +0000
Message-ID: <306481.c2225181684@nixpkgs.nixlore.dev>
In-Reply-To: <306481@nixpkgs.nixlore.dev>
References: <306481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306481#issuecomment-2225181684
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After editing it to 35 and moving the hidden character (`\x1b`? Just copied it, forgot how to input it) in front of `${msg}`

Old nix:

![image](https://github.com/user-attachments/assets/d4fc7f6e-71c4-43c0-b34f-5e3fbb978b8a)

New nix:

![image](https://github.com/user-attachments/assets/aeb2cdf5-826a-4cbf-a009-0c8e4738fa1f)
