From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyspersecond: init at 8.9
Date: Fri, 08 Mar 2024 21:26:34 +0000
Message-ID: <281495.c1986442216@nixpkgs.nixlore.dev>
In-Reply-To: <281495@nixpkgs.nixlore.dev>
References: <281495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281495#issuecomment-1986442216
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work! Some suggestions:

- KeysPerSecond v8.9 has been released.
- Add the flag `-Dsun.java2d.opengl=true` in the command wrapper; otherwise, the background color cannot be translucent.
- Could you please also add a desktop entry?
