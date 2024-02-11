From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sun, 11 Feb 2024 19:00:39 +0000
Message-ID: <287512.c1937839109@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#issuecomment-1937839109
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I said, I don't need the capabilities anymore.

> I'm not sure what migration path would even make sense to provide...

I'd say at a minimum there should be an error that says `enableTestRemote` has been changed to `TestDevices`. That way users don't have to search for this MR and figure out what happened to break their config.
