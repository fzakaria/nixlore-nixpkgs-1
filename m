From: "azmeuk" <azmeuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Canaille: Web frontend not configurable, CLI crashes
Date: Wed, 19 Mar 2025 13:01:31 +0000
Message-ID: <377713.c2736556837@nixpkgs.nixlore.dev>
In-Reply-To: <377713@nixpkgs.nixlore.dev>
References: <377713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377713#issuecomment-2736556837
X-GitHub-Login: azmeuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars the `ImportError: cannot import name 'setup_themer' from 'canaille.app.templating'` issue was a real issue, but has been fixed in the recent Canaille versions. (You were using 0.0.57, but 0.0.68 is out now).
