From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/hyprland:_bump_of_nixpkgs_causes_`error:_=E2=80=98mkI?= =?utf-8?q?f=E2=80=99_called_with_a_non-Boolean_condition`?=
Date: Mon, 21 Apr 2025 02:17:56 +0000
Message-ID: <400287.c2817496866@nixpkgs.nixlore.dev>
In-Reply-To: <400287@nixpkgs.nixlore.dev>
References: <400287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400287#issuecomment-2817496866
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit: https://github.com/NixOS/nixpkgs/commit/ae711c3e33a9143e92cb1108b537321a365947f6 (while glancing over https://github.com/NixOS/nixpkgs/compare/60e405b241edb6f0573f3d9f944617fe33ac4a73...3b5d63ccaed2b178edc7d3278c5c6ffa625be8d1)

@getchoo explain yourself, please
