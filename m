From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscaler: 1.4.1 -> 1.5.0
Date: Wed, 30 Apr 2025 07:38:27 +0000
Message-ID: <402882.c2841087055@nixpkgs.nixlore.dev>
In-Reply-To: <402882@nixpkgs.nixlore.dev>
References: <402882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402882#issuecomment-2841087055
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected upstream, the issue seems to be `https://gitlab.gnome.org/World/Upscaler/-/commit/634f62333c79d2e6e65112d2c81fccb0c0fc4c80`
