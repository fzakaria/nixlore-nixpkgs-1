From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Mon, 15 Jul 2024 19:01:23 +0000
Message-ID: <288443.c2229185960@nixpkgs.nixlore.dev>
In-Reply-To: <288443@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#issuecomment-2229185960
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rewritten and greatly simplified the module. Rather than creating an option for every upstream environment variable, I've replaced them with a single `settings` option that accepts any variable in uppercase snake case. The submodule only defines the necessary options for determining which ports needs to be opened.
