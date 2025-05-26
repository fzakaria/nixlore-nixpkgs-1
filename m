From: "noggynoggy" <noggynoggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lolcat: `Source locally installed gems is ignoring because it is missing extensions`
Date: Mon, 26 May 2025 12:30:48 +0000
Message-ID: <400243.c2909582301@nixpkgs.nixlore.dev>
In-Reply-To: <400243@nixpkgs.nixlore.dev>
References: <400243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400243#issuecomment-2909582301
X-GitHub-Login: noggynoggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tipp: If you use lolcat in some simple shell script, you can redirect its error to dev null (`echo Rainbow | lolcat 2> /dev/null`) making the error not clutter your terminal.
