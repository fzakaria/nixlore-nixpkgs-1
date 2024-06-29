From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Sat, 29 Jun 2024 22:16:31 +0000
Message-ID: <309100.c2198360434@nixpkgs.nixlore.dev>
In-Reply-To: <309100@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#issuecomment-2198360434
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

R.E `bin/astro-ls` not being executable:

That isn't the case here, both the symlink and the file it points to are both marked executable. I'm still not sure why patchShebangs doesn't work.
