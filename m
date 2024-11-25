From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix install names on Darwin
Date: Mon, 25 Nov 2024 14:15:07 +0000
Message-ID: <358079.c2498136210@nixpkgs.nixlore.dev>
In-Reply-To: <358079@nixpkgs.nixlore.dev>
References: <358079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358079#issuecomment-2498136210
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’re still doing this `install_name_tool` stuff unnecessarily on `master`, right? So I guess we’ll want a `master`/24.11 version of this PR afterwards, too, or am I misunderstanding?
