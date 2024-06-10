From: "Codeleiche" <Codeleiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Odoo does not start - Internal Server Error
Date: Mon, 10 Jun 2024 20:10:56 +0000
Message-ID: <288570.c2159198783@nixpkgs.nixlore.dev>
In-Reply-To: <288570@nixpkgs.nixlore.dev>
References: <288570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288570#issuecomment-2159198783
X-GitHub-Login: Codeleiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got a solution for that, in my case it was the database and I solved it via `odoo -i base -d <USER>` you also need that user with a database in postgres
