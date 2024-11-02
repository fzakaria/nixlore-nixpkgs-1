From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baidupcs-go: init at 3.9.5
Date: Sat, 02 Nov 2024 04:53:13 +0000
Message-ID: <312973.c2452866096@nixpkgs.nixlore.dev>
In-Reply-To: <312973@nixpkgs.nixlore.dev>
References: <312973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312973#issuecomment-2452866096
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, `versionCheckHook` doesn't respect `mainProgram` unless I explicitly set `versionCheckProgram`. I do not know if this is a bug or not.

No, because `meta` isn't passed into the build environment, as it should not change derivation hash.
