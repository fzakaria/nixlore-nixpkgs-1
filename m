From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Sun, 05 Jan 2025 02:12:43 +0000
Message-ID: <370076.c2571472874@nixpkgs.nixlore.dev>
In-Reply-To: <370076@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#issuecomment-2571472874
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure `systemdMinimal` needs to set `withOpenssl = false;` and `withGcrypt = false;`, right?

seems absolutely reasonable. amended that into the commit.
