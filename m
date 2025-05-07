From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperblobs: init at 2.8.0
Date: Wed, 07 May 2025 14:03:36 +0000
Message-ID: <404422.c2858729211@nixpkgs.nixlore.dev>
In-Reply-To: <404422@nixpkgs.nixlore.dev>
References: <404422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404422#issuecomment-2858729211
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How will users use it? If it's only accessible through API calls, it shouldn't be packaged.

Perhaps it would be more appropriate to package this [as a node package](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#adding-and-updating-javascript-packages-in-nixpkgs-javascript-adding-or-updating-packages) then, since it's a node library.
