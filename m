From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: the wrapper fails to build with `extraPrefsFiles` as a list of relative paths
Date: Fri, 11 Apr 2025 11:24:09 +0000
Message-ID: <397907.c2796626225@nixpkgs.nixlore.dev>
In-Reply-To: <397907@nixpkgs.nixlore.dev>
References: <397907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397907#issuecomment-2796626225
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now it works. Kinda weird that options of a singular type `path` (`environment.etc.FILE.source`, `sops.defaultSopsFile`) allow using just `./file.path`, but `listOf path` ones don't
