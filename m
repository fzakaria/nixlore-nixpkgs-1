From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffcast: 2.5.0 -> 2.5.1
Date: Fri, 16 Feb 2024 16:42:43 +0000
Message-ID: <282510.c1948854896@nixpkgs.nixlore.dev>
In-Reply-To: <282510@nixpkgs.nixlore.dev>
References: <282510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282510#issuecomment-1948854896
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke some `ffcast` functionality. Now, it complains about a missing `awk` dependency at runtime.
