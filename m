From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: init at 0.7.22
Date: Wed, 27 Mar 2024 13:34:05 +0000
Message-ID: <299465.c2022785145@nixpkgs.nixlore.dev>
In-Reply-To: <299465@nixpkgs.nixlore.dev>
References: <299465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299465#issuecomment-2022785145
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres should I do something like `find -name "*.ts" | xargs rm` to clean up the typescript files that are not needed ?

Ideally you should do this right after compilation, since the idea is to not install these.

P.S.: use `rm -f` on this xargs command.
