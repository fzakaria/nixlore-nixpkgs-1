From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh extraPacakges doesn't work
Date: Thu, 18 Jul 2024 11:30:33 +0000
Message-ID: <326339.c2236272121@nixpkgs.nixlore.dev>
In-Reply-To: <326339@nixpkgs.nixlore.dev>
References: <326339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326339#issuecomment-2236272121
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behavior was changed in https://github.com/NixOS/nixpkgs/pull/314728, which includes a refactor, and the top-level xonsh package is not the wrapper now. I'm restoring the original behavior in https://github.com/NixOS/nixpkgs/pull/325813.
