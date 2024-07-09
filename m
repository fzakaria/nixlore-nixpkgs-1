From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: refactor internal mkLicense to avoid future typo bugs
Date: Tue, 09 Jul 2024 07:15:11 +0000
Message-ID: <325384.c2216785288@nixpkgs.nixlore.dev>
In-Reply-To: <325384@nixpkgs.nixlore.dev>
References: <325384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325384#issuecomment-2216785288
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should have thought of this :) The // stuff in that CUDA package made me assume that there was no real way to get reliable checking,

We definitely want to make this less ad hoc
