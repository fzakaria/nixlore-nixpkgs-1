From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: hardcode gsettings schemas
Date: Sun, 10 Dec 2023 18:24:49 +0000
Message-ID: <271037.c1849042380@nixpkgs.nixlore.dev>
In-Reply-To: <271037@nixpkgs.nixlore.dev>
References: <271037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271037#issuecomment-1849042380
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we then remove them from all the wrapper?

Yeah, hopefully, this would make `wrapGAppsHook` in QT apps obsolete. Will require testing though.
