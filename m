From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.9.0 -> 4.9.1
Date: Wed, 18 Sep 2024 23:36:04 +0000
Message-ID: <331445.c2359628108@nixpkgs.nixlore.dev>
In-Reply-To: <331445@nixpkgs.nixlore.dev>
References: <331445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2359628108
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I have decided to mark `lean4` as broken on darwin, due to the challenges with OfBorg. See for example [the 10 day time in the queue (at the time of writing) here](https://github.com/NixOS/nixpkgs/pull/331445/checks?check_run_id=29832095883) and [this timeout](https://github.com/NixOS/nixpkgs/pull/331445/checks?check_run_id=29949634100) (edit: these links are now broken, I am not sure how to fix that).
![image](https://github.com/user-attachments/assets/c5d46f09-938f-4e3c-8d83-9fec967c30fc)

For those using macOS (and even for many on Linux), following the official instructions to install Lean here is a good alternative option: https://lean-lang.org/download/.
