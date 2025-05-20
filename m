From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-celery-results: 2.5.1 -> 2.6.0
Date: Tue, 20 May 2025 11:29:54 +0000
Message-ID: <406927.c2893998856@nixpkgs.nixlore.dev>
In-Reply-To: <406927@nixpkgs.nixlore.dev>
References: <406927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406927#issuecomment-2893998856
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @a-kenji.  The failure is probably caused by https://github.com/paperless-ngx/paperless-ngx/blob/v2.15.3/pyproject.toml#L29, which only accepts 2.5.x.
