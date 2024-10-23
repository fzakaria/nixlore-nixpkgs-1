From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Wed, 23 Oct 2024 15:49:03 +0000
Message-ID: <350736.c2432695292@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2432695292
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating an entire Python package (and package itself) feels way overkill for an update script, which seems (hard to tell from my phone) to be contained in a single Python file. Unless there is library usage I'm not seeing, it would be preferable to condense that down to a single script file if possible.

(Which for the record, I am definitely for using Python for the update script. An entire Python package just feels a bit overkill.)

Will make a more proper review when I'm both on my laptop and feeling better
