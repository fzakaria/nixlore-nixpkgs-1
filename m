From: "Prince527GitHub" <Prince527GitHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbar: init at 0-unstable-2026-08-12
Date: Tue, 08 Jul 2025 13:58:44 +0000
Message-ID: <422396.c3049083104@nixpkgs.nixlore.dev>
In-Reply-To: <422396@nixpkgs.nixlore.dev>
References: <422396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422396#issuecomment-3049083104
X-GitHub-Login: Prince527GitHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i'm trying sysbar on a vm (x86_64-linux) that ive setup the configs in `/usr/share/sys64/bar` but it just crashes.
![image](https://github.com/user-attachments/assets/e96d9e7d-fbb6-4ce5-b1a7-b9822d2acc68)

So I decided to try out a [flake](https://github.com/LMacrini/system64fumo-flakes) and that works fine.
![image](https://github.com/user-attachments/assets/74c348b2-8290-4aef-a31d-c7ac13ecd3a7)
