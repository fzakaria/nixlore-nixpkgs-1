From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-auditlog: 3.0.0 -> 3.1.2
Date: Tue, 20 May 2025 11:20:39 +0000
Message-ID: <408945.c2893974685@nixpkgs.nixlore.dev>
In-Reply-To: <408945@nixpkgs.nixlore.dev>
References: <408945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408945#issuecomment-2893974685
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @a-kenji.  The failure is probably caused by https://github.com/paperless-ngx/paperless-ngx/blob/v2.15.3/pyproject.toml#L28, which only accepts 3.0.x.
