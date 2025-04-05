From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 16:26:43 +0000
Message-ID: <396271.c2780913793@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780913793
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rationale for including it at that time (when mysql80 was still in buildInputs) was primarily as a "belt-and-suspenders" or precautionary measure. So it was to ensure the bundled Qt MySQL plugin (libqsqlmysql.so) uses the libmysqlclient.so provided by the mysql80 package from Nixpkgs, rather than potentially failing to find the exact libmysqlclient.so.21 it was originally linked against.

But yes it was also for testing and it works just fine. I'm talking edge cases I don't know of.
