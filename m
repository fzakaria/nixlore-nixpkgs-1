From: "SirStone" <SirStone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: translation is missing for task "sync_repo_licenses"
Date: Mon, 02 Jun 2025 13:47:15 +0000
Message-ID: <413172.c2930823745@nixpkgs.nixlore.dev>
In-Reply-To: <413172@nixpkgs.nixlore.dev>
References: <413172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413172#issuecomment-2930823745
X-GitHub-Login: SirStone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my locale
```
$ locale -a
C
C.utf8
en_US.utf8
POSIX
```

this is grepping the INIs locales on my machine

``` 
$ cat /var/lib/gitea/conf/locale/* |grep sync_repo_licenses
dashboard.sync_repo_licenses=Synchronizovat licence repozitáře
dashboard.sync_repo_licenses = Sync repo licenses
dashboard.sync_repo_licenses=Synchroniser les licences du dépôt
dashboard.sync_repo_licenses=Sioncronaigh ceadúnais repo
dashboard.sync_repo_licenses=リポジトリライセンスの同期
dashboard.sync_repo_licenses=Sincronizar licenças do repositório
dashboard.sync_repo_licenses=重新仓库许可证探测
```

The discrepancy I notice now that you linked the sources is that in the INI is present as **"dashboard.sync_repo_licenses"** but the service is failing asking to add **"admin.dashboard.sync_repo_licenses"**
