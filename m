From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: introduce `mirror://`
Date: Mon, 09 Jun 2025 09:54:36 +0000
Message-ID: <414807.c2955288632@nixpkgs.nixlore.dev>
In-Reply-To: <414807@nixpkgs.nixlore.dev>
References: <414807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414807#issuecomment-2955288632
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this change is actually necessary. Did you have problems with downloading from downloads.jetbrains.com? From what I see jetbrains.com also just links to downloads. 
Also there is a discussion about whether we want to have that many mirrors #409110

---

to your side-comment: modern nixpkgs-review downloads the GitHub eval report, when you have the `gh` cli installed locally and are logged in.
