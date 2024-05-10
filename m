From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix pygobject3
Date: Fri, 10 May 2024 09:17:17 +0000
Message-ID: <310291.r2049676806@nixpkgs.nixlore.dev>
In-Reply-To: <310291@nixpkgs.nixlore.dev>
References: <310291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310291#pullrequestreview-2049676806
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `wrapGAppsNoGuiHook` with `dontWrapGApps = true` and passing `${gappsWrapperArgs[@]}` to `wrapProgram`?
