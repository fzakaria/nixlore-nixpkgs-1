From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.resumeDevice: document this needs to be specified for systemd stage1
Date: Tue, 20 Feb 2024 18:18:27 +0000
Message-ID: <278122.c1954804372@nixpkgs.nixlore.dev>
In-Reply-To: <278122@nixpkgs.nixlore.dev>
References: <278122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278122#issuecomment-1954804372
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that systemd 255 has been released, I've just tested this and it doesn't appear to be the case.  If I don't specify this option my machine never resumes from hibernation.  If this is expected behavriour, should I raise an issue?
