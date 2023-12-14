From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install postgreSQL extension pgTAP 1.3.1
Date: Thu, 14 Dec 2023 16:07:40 +0000
Message-ID: <272232.c1856127205@nixpkgs.nixlore.dev>
In-Reply-To: <272232@nixpkgs.nixlore.dev>
References: <272232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272232#issuecomment-1856127205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. Use PostgreSQL 15 with the pgTAP extension

Please try the services.postgresql.extraPlugins option. It could be ondoing your override.
