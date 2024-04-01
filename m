From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: disable support for DSA keys by default
Date: Mon, 01 Apr 2024 15:18:21 +0000
Message-ID: <300716.c2029933366@nixpkgs.nixlore.dev>
In-Reply-To: <300716@nixpkgs.nixlore.dev>
References: <300716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300716#issuecomment-2029933366
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also tempted to disable it by default right now:
* it's 2024 and OpenSSH disable DSA keys at runtime for quite a long time
* upstream expects to disable the support by default this year (so during 24.05 support range)
* definitive removal is planned for 2025, dropping support right now will give 24.05 users a heads up while still giving them the possibility to re-enable it if needed
