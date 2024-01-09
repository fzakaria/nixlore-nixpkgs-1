From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-design-demo: init at unstable-2024-01-08
Date: Tue, 09 Jan 2024 22:34:04 +0000
Message-ID: <266376.c1883907281@nixpkgs.nixlore.dev>
In-Reply-To: <266376@nixpkgs.nixlore.dev>
References: <266376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266376#issuecomment-1883907281
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tested it, but unfortunately that's not sufficient. `import` is different from `!include` in terms of working directory -- the former uses the directory that contains the included file, and the later uses that of the including file.

Been fixed now :)
