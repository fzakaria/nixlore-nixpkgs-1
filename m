From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question / Request: rofimoji as rofi mode
Date: Wed, 09 Apr 2025 02:10:05 +0000
Message-ID: <394618.c2788109013@nixpkgs.nixlore.dev>
In-Reply-To: <394618@nixpkgs.nixlore.dev>
References: <394618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394618#issuecomment-2788109013
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how the `plugins` option for `rofi` works, but the recommended command to run Rofimoji as a mode works: `rofi -modi "emoji:rofimoji" -show emoji`, <https://github.com/fdw/rofimoji?tab=readme-ov-file#as-a-rofi-mode>.
