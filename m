From: "ndw" <ndw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsltng: init at 2.5.0
Date: Sat, 02 Nov 2024 16:21:06 +0000
Message-ID: <352804.c2453038095@nixpkgs.nixlore.dev>
In-Reply-To: <352804@nixpkgs.nixlore.dev>
References: <352804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352804#issuecomment-2453038095
X-GitHub-Login: ndw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What failures are you seeing related to `saxonche`? I just removed it from my system and it still builds for me. It appears only to be used in `linkcheck.py` which (I think) is allowed to fail during the build.
