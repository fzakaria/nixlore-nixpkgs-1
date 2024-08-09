From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20240116.2 -> 20240722.0
Date: Fri, 09 Aug 2024 11:59:36 +0000
Message-ID: <331612.c2277785631@nixpkgs.nixlore.dev>
In-Reply-To: <331612@nixpkgs.nixlore.dev>
References: <331612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331612#issuecomment-2277785631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gtest does not consume abseil-cpp

It does optionally https://github.com/google/googletest/blob/main/googletest/include/gtest/gtest-message.h#L59-L62
