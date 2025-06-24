From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix darwin install
Date: Tue, 24 Jun 2025 11:04:28 +0000
Message-ID: <417795.c2999877715@nixpkgs.nixlore.dev>
In-Reply-To: <417795@nixpkgs.nixlore.dev>
References: <417795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417795#issuecomment-2999877715
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@imincik The build must have been broken from the beginning (before my PR). Adding a check for Python imports simply exposed it. I don't know if I have any other ideas on how to fix it. Maybe @sikmir could help?
