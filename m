From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: the wrapper fails to build with `extraPrefsFiles` as a list of relative paths
Date: Fri, 11 Apr 2025 11:55:25 +0000
Message-ID: <397907.c2796701238@nixpkgs.nixlore.dev>
In-Reply-To: <397907@nixpkgs.nixlore.dev>
References: <397907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397907#issuecomment-2796701238
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, found a bit more: the same happens when I build standalone Librewolf (or Firefox) and override it like the module does. So it's more of a package issue. (@mweinelt, hope you don't mind me pinging you twice)
