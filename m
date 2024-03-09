From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyspersecond: init at 8.9
Date: Sat, 09 Mar 2024 00:05:23 +0000
Message-ID: <281495.c1986584426@nixpkgs.nixlore.dev>
In-Reply-To: <281495@nixpkgs.nixlore.dev>
References: <281495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281495#issuecomment-1986584426
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't seem to be able to use the colors set in the color selector (bug?), so I don't know if the transparency fix works or not.

In the color config interface, there is a checkbox saying "enable custom colors". You need check that on.

Upon second thought, I think enabling this flag in the command wrapper may cause some problems when OpenGL is not supported? I do not have an environment to test that, though.
