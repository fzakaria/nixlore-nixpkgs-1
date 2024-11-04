From: "JonasFranke" <JonasFranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Mon, 04 Nov 2024 18:04:52 +0000
Message-ID: <350966.c2455375422@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2455375422
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but has anyone even launched it using this package? Is the launcher downloading its own java? If yes then most probably this has to be rewritten with FHS env

The settings tab in the launcher says that it detects the java path automatically, so it doesn't download java.
I haven't figured out how to launch it using this pkg yet, but that's 'cause I don't know how nix works
