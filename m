From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 3.3.2 -> 3.4.2
Date: Tue, 08 Apr 2025 20:54:00 +0000
Message-ID: <394129.c2787638050@nixpkgs.nixlore.dev>
In-Reply-To: <394129@nixpkgs.nixlore.dev>
References: <394129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394129#issuecomment-2787638050
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also now updated the update script and plugins.

I think this PR is not backportable as is because of the explicit postgresql requirement in the module :/ And I also don't know how strictly discourse wants to have a specific postgresql version.
