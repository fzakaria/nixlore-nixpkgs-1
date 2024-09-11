From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: add qtwayland to ensure wayland platform support
Date: Wed, 11 Sep 2024 12:00:12 +0000
Message-ID: <341028.c2343472845@nixpkgs.nixlore.dev>
In-Reply-To: <341028@nixpkgs.nixlore.dev>
References: <341028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341028#issuecomment-2343472845
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But how would we provide plugins for older Qt versions?

The same way older Qt packages are provided? Not loading plugins of other version is a better UX than a crash IMO.
