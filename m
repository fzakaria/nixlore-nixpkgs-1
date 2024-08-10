From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyprland: 0.41.2 -> 0.42.0; aquamarine: 0.2.0 -> 0.3.1
Date: Sat, 10 Aug 2024 04:00:10 +0000
Message-ID: <333074.c2278991192@nixpkgs.nixlore.dev>
In-Reply-To: <333074@nixpkgs.nixlore.dev>
References: <333074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333074#issuecomment-2278991192
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need to hold back Hyprland update because plugins could not catch up? Hyprland plugins depend on `hyprland`, not the other way around.
