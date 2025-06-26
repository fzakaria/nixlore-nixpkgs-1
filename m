From: "TymanWasTaken" <TymanWasTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_yaak_2025.1.2_=E2=86=92_2025.4.0?=
Date: Thu, 26 Jun 2025 22:52:20 +0000
Message-ID: <420347.c3010419465@nixpkgs.nixlore.dev>
In-Reply-To: <420347@nixpkgs.nixlore.dev>
References: <420347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420347#issuecomment-3010419465
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just noticed that the `meta.mainProgram` attribute is wrong, I believe it should be `yaak-app` instead

EDIT: And after some testing I just noticed that the nixpkgs version of yaak is broken on my laptop, it doesn't show any sidebar or top bar, meaning it is just a blank window with some help text. Since the DE titlebar is disabled, you can't press an X to close it either.
Running both the 2025.4.0 & 2025.2.1 appimages do not have this problem.
