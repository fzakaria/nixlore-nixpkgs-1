From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] norisk-client: init at 0.5.10
Date: Tue, 22 Oct 2024 18:22:34 +0000
Message-ID: <349304.c2429957024@nixpkgs.nixlore.dev>
In-Reply-To: <349304@nixpkgs.nixlore.dev>
References: <349304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349304#issuecomment-2429957024
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BachErik you can edit the webkitgtk dependency, remove the `_4_0` from it and try rebuilding locally, for me it works both ways.
