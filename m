From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 26 Apr 2025 18:25:08 +0000
Message-ID: <392804.c2832508439@nixpkgs.nixlore.dev>
In-Reply-To: <392804@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#issuecomment-2832508439
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `/master` is invalid. Remotes are independent of branches.

Example how it should look
![image](https://github.com/user-attachments/assets/4fcb8b3a-f456-4e52-b0d7-37753feb180a)

Fix it with:
```
git remote set-url upstream https://github.com/NixOS/nixpkgs
```

then repeat fetch and rebase
