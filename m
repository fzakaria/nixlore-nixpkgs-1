From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gettext: 0.21.1 -> 0.22.4
Date: Thu, 25 Jan 2024 06:34:08 +0000
Message-ID: <279197.c1909439681@nixpkgs.nixlore.dev>
In-Reply-To: <279197@nixpkgs.nixlore.dev>
References: <279197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279197#issuecomment-1909439681
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it’s going to require Darwin bootstrap changes to have gettext use CoreServices. I made some progress tonight, but I’ll need to work on it some more tomorrow.
