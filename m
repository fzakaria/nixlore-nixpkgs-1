From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Permissions for mediawiki Uploads
Date: Fri, 05 Jan 2024 05:07:06 +0000
Message-ID: <278842.c1878131406@nixpkgs.nixlore.dev>
In-Reply-To: <278842@nixpkgs.nixlore.dev>
References: <278842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278842#issuecomment-1878131406
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `chmod -R wwwrun` on `/var/lib/mediawiki` resolves the issue -- i.e. allows image uploads to be _shown_/read after uploaded.
