From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: init at 0.10.3-etke39
Date: Mon, 14 Apr 2025 17:44:38 +0000
Message-ID: <397055.c2802435580@nixpkgs.nixlore.dev>
In-Reply-To: <397055@nixpkgs.nixlore.dev>
References: <397055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397055#issuecomment-2802435580
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally yes if the other upstream is dead then we can do that. we're close to branch off so maybe after that. (we can get this pr in before that too just not the replace)

~~the package synapse-admin has recently gotten features. stuff like support for the configuration: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sy/synapse-admin/package.nix#L13-L17 (which this version of synapse-admin also supports). that could be ported over.~~ oh wait it's in passthru

also if the new upstream uses/starts to use the newer yarn it could be taken from there
