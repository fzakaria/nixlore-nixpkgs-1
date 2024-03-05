From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sql-migrate: init at 1.6.1
Date: Tue, 05 Mar 2024 19:36:05 +0000
Message-ID: <292579.c1979498237@nixpkgs.nixlore.dev>
In-Reply-To: <292579@nixpkgs.nixlore.dev>
References: <292579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292579#issuecomment-1979498237
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `sql-migrate --version` I get `dev` rather than the expected `1.6.1`.  In order to get this to print, you have to set the build version when compiling.  It is read [here](https://github.com/rubenv/sql-migrate/blob/bc5e259a9623795fe565877f8b711b78a2bc2933/sql-migrate/config.go#L114)
