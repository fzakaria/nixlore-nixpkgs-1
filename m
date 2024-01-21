From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Sun, 21 Jan 2024 19:45:45 +0000
Message-ID: <274554.c1902740950@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-1902740950
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just gtk4. For me it's mostly gtk3 apps with some exceptions, whereas gtk4 apps all work normally. I've tested the following apps: GTK3 (Tilix :x:  , Terminator :x: , Meld :x:, Gnome Disks :green_circle: ) and GTK4 (BlackBox   :green_circle: , Console   :green_circle: , Gedit   :green_circle: , Blanket  :green_circle:). For apps that show in white style gtk inspector shows an unset theme, but setting it and/or toggling "Dark Variant" doesn't change anything:
![image](https://github.com/NixOS/nixpkgs/assets/209175/6570f81b-4527-4bb0-90ea-2f4c744ece95)
![image](https://github.com/NixOS/nixpkgs/assets/209175/311a4731-711f-4eea-a701-4ee7f6f7b7c8)
