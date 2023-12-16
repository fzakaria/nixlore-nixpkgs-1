From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: unstable-2023-09-17 -> 0.1.3
Date: Sat, 16 Dec 2023 01:48:18 +0000
Message-ID: <273965.r1785101926@nixpkgs.nixlore.dev>
In-Reply-To: <273965@nixpkgs.nixlore.dev>
References: <273965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273965#pullrequestreview-1785101926
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff looks good, but when trying to run the program it throws:
![image](https://github.com/NixOS/nixpkgs/assets/80165193/83804944-9bf9-453d-b2fc-0ef03149d656)

i'm on x86-64_linux/nixos/unstable/sway. any other steps that need to be taken on nixos for this program to work should be documented in meta.longDescription.
