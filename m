From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuredatastudio: 1.44.1 -> 1.48.1
Date: Mon, 08 Jul 2024 18:00:10 +0000
Message-ID: <325596.c2214842156@nixpkgs.nixlore.dev>
In-Reply-To: <325596@nixpkgs.nixlore.dev>
References: <325596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325596#issuecomment-2214842156
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further inspection it seems there is another build error:
``` 
> mv: cannot stat '/nix/store/i3br3icrhl04b2k1pdbig7zapq956k0r-azuredatastudio-1.44.1/azuredatastudio/resources/app/extensions/mssql/sqltoolsservice/Linux/4.7.1.6/MicrosoftSqlToolsServiceLayer': No such file or directory  
For full logs, run 'nix log /nix/store/rnsllh4v960war2v9rh8yaa0mycbgsw7-azuredatastudio-1.44.1.drv'.
```
