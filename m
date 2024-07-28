From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Sun, 28 Jul 2024 05:54:36 +0000
Message-ID: <330577.c2254354140@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2254354140
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to add, it seems this library wasn't added to the derivation either...not that it fixes my Vulkan issue, but it may be causing some other issues!
![image](https://github.com/user-attachments/assets/b6a396d9-bef6-431f-9694-4c76254966ef)
