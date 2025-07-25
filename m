From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: 3.2.2 -> 3.3.1
Date: Fri, 25 Jul 2025 14:02:15 +0000
Message-ID: <424973.c3117937358@nixpkgs.nixlore.dev>
In-Reply-To: <424973@nixpkgs.nixlore.dev>
References: <424973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424973#issuecomment-3117937358
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to do `export HOME=/tmp/foo` to avoid to use my own settings, but same error. I'm also surprised, why does the error message mentions qt-5?

Try `QT_PLUGIN_PATH=`. This will however break theming and input method
