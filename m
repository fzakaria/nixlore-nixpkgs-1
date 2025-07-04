From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bookstack: new module issues with mandatory DB_PASSWORD_FILE option
Date: Fri, 04 Jul 2025 06:29:07 +0000
Message-ID: <422234.c3034689288@nixpkgs.nixlore.dev>
In-Reply-To: <422234@nixpkgs.nixlore.dev>
References: <422234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422234#issuecomment-3034689288
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the change for passwordless mysql login, but I think one is better served using `services.mysql.ensureUsers` and `services.mysql.ensureDatabases` for automatic database creation. @HritwikSinghal can you test the PR and let me know if the changes work?
