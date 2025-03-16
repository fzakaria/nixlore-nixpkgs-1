From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: fix build failure
Date: Sun, 16 Mar 2025 05:33:57 +0000
Message-ID: <389711.c2727205904@nixpkgs.nixlore.dev>
In-Reply-To: <389711@nixpkgs.nixlore.dev>
References: <389711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389711#issuecomment-2727205904
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk  I think #388905 is the way to go so I will close this PR.
Since people seem to be relying on `libfprint-2-tod1-vfs0090` (#390101), let's figure out how to package it or at least provide an overlay to enable it.
