From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jextract_2023-11-27_(JDK_21)_=E2=86=92_22-j?= =?utf-8?q?extract+3-13_(2024/2/21)?=
Date: Fri, 22 Mar 2024 17:41:26 +0000
Message-ID: <293102.c2015595581@nixpkgs.nixlore.dev>
In-Reply-To: <293102@nixpkgs.nixlore.dev>
References: <293102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293102#issuecomment-2015595581
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can open a PR to update jextract after #295440 gets merged.

@SpriteOvO Considering the significant API changes between JDK 21 and 22, and the fact that jextract itself produces very differnt code if you have to use JDK21 (see https://cr.openjdk.org/~mcimadamore/panama/jextract_changes.html) , is there really value in keeping a jextract version compatible with JDK21?
