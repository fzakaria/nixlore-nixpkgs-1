From: "Flawake" <Flawake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add missing dependencies for font rendering
Date: Mon, 16 Jun 2025 20:11:58 +0000
Message-ID: <417264.c2977974658@nixpkgs.nixlore.dev>
In-Reply-To: <417264@nixpkgs.nixlore.dev>
References: <417264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417264#issuecomment-2977974658
X-GitHub-Login: Flawake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that all three of them are necessary. The mirror networking hud (see attached image) does not render properly without corefonts and dejavu_fonts. While it does render properly on other systems.

I find it especially weird that it seemed to come out of nowhere. There haven't been any updates to the hub and it's broken on editor versions that seemed to work in the past just fine (based on how new the issues are, I'm on nix since about a week).

I'll add the comment as requested.

![image](https://github.com/user-attachments/assets/dc6f7e0d-895e-4641-b9b8-8c3dd20127b6)
