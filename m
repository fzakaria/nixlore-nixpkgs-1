From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.14.7 -> 1.14.8
Date: Wed, 04 Dec 2024 09:06:25 +0000
Message-ID: <356202.c2516625114@nixpkgs.nixlore.dev>
In-Reply-To: <356202@nixpkgs.nixlore.dev>
References: <356202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356202#issuecomment-2516625114
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StefanSchroeder not yet, the fix is kinda ready, but it creates broken *.elfs on non-x86 platforms and I'm working on it (https://github.com/NixOS/patchelf/pull/544).
