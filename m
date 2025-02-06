From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprpaper: needs patch to remove hard-coded path to /bin/bash
Date: Thu, 06 Feb 2025 14:55:19 +0000
Message-ID: <379770.c2640055378@nixpkgs.nixlore.dev>
In-Reply-To: <379770@nixpkgs.nixlore.dev>
References: <379770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379770#issuecomment-2640055378
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, we do can do a simple `substituteInPlace`.
