From: "eyeinsky" <eyeinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Fri, 26 Jan 2024 09:54:36 +0000
Message-ID: <278277.c1911772716@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1911772716
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eyeinsky I got the update to 23.11 which incorporates the update which now just gets fusermount failing with an exit status of 1. But looking at service definition it already appears to have `PrivateTmp = true;` in it.

Ah, it was the reverse, @kf5grd said commenting it out helped, i.e setting it to `false` (I guess that is the deafult).
