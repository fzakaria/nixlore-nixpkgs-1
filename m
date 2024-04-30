From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm: nixos /var/lib/AccountsService/users/$username file is patched by services.displayManager.preStart
Date: Tue, 30 Apr 2024 15:13:30 +0000
Message-ID: <307993.c2085611760@nixpkgs.nixlore.dev>
In-Reply-To: <307993@nixpkgs.nixlore.dev>
References: <307993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307993#issuecomment-2085611760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is. The fact that `set-session.py` is using `preStart` is an internal detail that may change. And in the other direction, other options might start adding code to `preStart`, which would be disabled by your hack as well.

 If you do not want to call `set-session.py`, just stop setting `defaultSession`.
