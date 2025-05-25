From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: 0-unstable-2025-05-16 -> pg_yregress/v0.3.0-unstable-2025-06-03
Date: Sun, 25 May 2025 14:01:13 +0000
Message-ID: <410685.c2907844133@nixpkgs.nixlore.dev>
In-Reply-To: <410685@nixpkgs.nixlore.dev>
References: <410685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410685#issuecomment-2907844133
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although, auto-updating might work better if we split the whole thing into separate packages for each extension and then follow the respective tags for each. Otherwise we'd be following every commit to master, which might not be what we want?
