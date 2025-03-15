From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Sat, 15 Mar 2025 16:52:40 +0000
Message-ID: <388827.c2726782220@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2726782220
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The developer of Legcord suggests that you build the core Legcord first and then build Venmic separately and copy the built binary into the folder Legcord expects it to be in. So, maybe a new drv for Venmic?
https://github.com/Legcord/Legcord/blob/dev/scripts/copyVenmic.mts
![image](https://github.com/user-attachments/assets/7beb0cae-b2f6-4e7d-9fe7-6d0dd9f29ddc)
