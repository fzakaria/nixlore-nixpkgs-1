From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: init at 2.0.0-beta.6
Date: Tue, 19 Nov 2024 23:08:03 +0000
Message-ID: <342893.c2486932205@nixpkgs.nixlore.dev>
In-Reply-To: <342893@nixpkgs.nixlore.dev>
References: <342893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342893#issuecomment-2486932205
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could but i think it'd be way too fragile dependency tree resolving wise (e.g. yarn may produce a diff. tree that npm would need to call out to the internet to fix etc.)
