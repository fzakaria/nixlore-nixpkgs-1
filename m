From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hikounomizu @ 1.0.1 on Darwin
Date: Sat, 12 Oct 2024 17:07:42 +0000
Message-ID: <343325.c2408629230@nixpkgs.nixlore.dev>
In-Reply-To: <343325@nixpkgs.nixlore.dev>
References: <343325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343325#issuecomment-2408629230
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is inkscape a problem on darwin? It doesn't do anything that interferes with the sandbox as far as I know.

It requires access to `SystemAppearance` to do its work which isn't available by default. (It also tries to write to read-only directories but this is a minor issue).
