From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Mon, 23 Oct 2023 17:27:09 +0000
Message-ID: <262802.c1775675023@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-1775675023
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no, I mean to keep app.ini in a writable location (/var/lib/forgejo?) and overwrite it with the latest generated version in ExecStartPre

this is only tangentially related to the secrets issue here, but probably should be solved in preparation, as you noted
