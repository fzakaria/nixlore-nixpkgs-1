From: "caplod" <caplod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysqlBackup cannot backup database where the name contains a dot
Date: Wed, 10 Jan 2024 09:34:22 +0000
Message-ID: <279825.c1884491170@nixpkgs.nixlore.dev>
In-Reply-To: <279825@nixpkgs.nixlore.dev>
References: <279825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279825#issuecomment-1884491170
X-GitHub-Login: caplod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if I do that, mysql doesnt start because in `mysql-post-start` is the following line:

```
echo "CREATE DATABASE IF NOT EXISTS \``test.de`\`;"
```

the quotation is wrong.
