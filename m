From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Fri, 03 May 2024 09:55:42 +0000
Message-ID: <307731.c2092680519@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2092680519
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since the motivation of this PR is to fix upgrading failures

No, their problems also appear after rebooting. Next time maybe we'll go with a `stateVersion`.
