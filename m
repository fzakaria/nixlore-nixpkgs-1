From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Mon, 10 Jun 2024 13:12:26 +0000
Message-ID: <299343.c2158346406@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#issuecomment-2158346406
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the `Path=/usr/bin/` in the desktop entries makes those not work for sure. 

Perhaps wrapping it with some script which defaults to `$HOME/.local/share/oddworld`, but will otherwise do a `zenity --file-selection` dialog promting the user to locate their copy. Their choice can be persisted with a symlink
