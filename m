From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 LUKS using systemd-cryptenroll is broken
Date: Sat, 03 Jan 2026 00:19:31 +0000
Message-ID: <329135.c3706521536@nixpkgs.nixlore.dev>
In-Reply-To: <329135@nixpkgs.nixlore.dev>
References: <329135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329135#issuecomment-3706521536
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Image](https://github.com/user-attachments/assets/3ac346a6-d3f1-4da7-82ee-d18747d36250)

Alright here's what I got when booting up with the YubiKey plugged in, then enter pin, quickly unplug after pressing enter, then plugging in again after the second pin prompt comes up. This logs me in every time. I wonder though why 2 different prompts appear...
