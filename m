From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keycloak
Date: Thu, 06 Jun 2024 13:53:36 +0000
Message-ID: <317418.c2152599985@nixpkgs.nixlore.dev>
In-Reply-To: <317418@nixpkgs.nixlore.dev>
References: <317418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317418#issuecomment-2152599985
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a potential workaround you can try: https://access.redhat.com/solutions/65104

That is setting `-Dsun.zip.disableMemoryMapping=true`
