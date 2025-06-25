From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Wed, 25 Jun 2025 13:36:10 +0000
Message-ID: <419274.c3004811266@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3004811266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should use postgres but the following lines make me think different:

```
Jun 23 15:40:45 nixsv celery[1123]: Traceback (most recent call last):
Jun 23 15:40:45 nixsv celery[1123]: The above exception was the direct cause of the following exception:
Jun 23 15:40:45 nixsv celery[1123]: sqlite3.OperationalError: database is locked
Jun 23 15:40:45 nixsv celery[1123]:            ^^^^^^^^^^^^^^^^^^^^^^^^
Jun 23 15:40:45 nixsv celery[1123]:     return self.connection.commit()
```
