From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] WIP Add teamtalk5
Date: Wed, 19 Feb 2025 18:58:55 +0000
Message-ID: <376817.c2669509530@nixpkgs.nixlore.dev>
In-Reply-To: <376817@nixpkgs.nixlore.dev>
References: <376817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376817#issuecomment-2669509530
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... you're saying I just need to add qtwayland to my package set?

Unfortunately, yes. That seems to play better with the Qt plugin paradigm than including it in package inputs. At least, that's the case with Qt 6, I haven't tested with Qt 5 offhand.
