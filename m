From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open-Webui: Failed to initialize the database connection: unable to open database file
Date: Tue, 11 Aug 2026 01:14:45 +0000
Message-ID: <347469.c5247907175@nixpkgs.nixlore.dev>
In-Reply-To: <347469@nixpkgs.nixlore.dev>
References: <347469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347469#issuecomment-5247907175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not recommend to change DATA_DIR. Please mount your data directory to /var/lib/open-webui instead.
