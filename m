From: "matkijahenkilo" <matkijahenkilo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Tue, 16 Dec 2025 22:00:07 +0000
Message-ID: <369574.c3662597347@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3662597347
X-GitHub-Login: matkijahenkilo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NIXOS_OZONE_WL variable has some weird interactions with this package, it seems.
when setting it to true for the session or an specific application like Discord, it disables the possibility of writing anything in text boxes, it's just possible to erase what's inside of it already. When noting using this variable at all, GSR-UI works without any issues. Also dunno if it's of great relevance but the cursor also duplicates

(running this on kde plasma wayland, GSR 5.8.1, GSR-UI 1.8.0)

https://github.com/user-attachments/assets/461132df-3671-46cd-90f5-c1f743c945f5

I absolutely love this program, thank you for packaging it!
