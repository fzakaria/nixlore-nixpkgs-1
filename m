From: "etrigan63" <etrigan63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lensfun applications are missing
Date: Wed, 28 Feb 2024 12:06:22 +0000
Message-ID: <291860.c1968843934@nixpkgs.nixlore.dev>
In-Reply-To: <291860@nixpkgs.nixlore.dev>
References: <291860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291860#issuecomment-1968843934
X-GitHub-Login: etrigan63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `lensfun-update-data` without elevation it stores the DB in the user's .local/share folder. It has for years.
https://lensfun.github.io/manual/latest/lensfun-update-data.html
