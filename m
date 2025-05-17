From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gxml-0.20.4 serialization test failing with GLib 2.84
Date: Sat, 17 May 2025 14:17:35 +0000
Message-ID: <407969.c2888421812@nixpkgs.nixlore.dev>
In-Reply-To: <407969@nixpkgs.nixlore.dev>
References: <407969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407969#issuecomment-2888421812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I was able to reproduce.

Looks like it is the first `is_cpu` assertion here:

https://gitlab.gnome.org/GNOME/gxml/-/blob/a6538aa3347b1b51b10ef35e7bb44678d413b755/test/SerializationTest.vala?page=2#L1624


**Edit:** Bisecting.
