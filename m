From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: add commandLineArgs
Date: Mon, 17 Jun 2024 08:28:09 +0000
Message-ID: <319539.c2172630929@nixpkgs.nixlore.dev>
In-Reply-To: <319539@nixpkgs.nixlore.dev>
References: <319539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319539#issuecomment-2172630929
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the flags are electron-related, why not adding them to electron directly? An overlay that adds them once to electron would then solve the problem for all apps using it. @CrackTC can you provide an example of what you're trying to achieve?
