From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20240116.2 -> 20240722.0
Date: Tue, 06 Aug 2024 09:29:01 +0000
Message-ID: <331612.c2270821102@nixpkgs.nixlore.dev>
In-Reply-To: <331612@nixpkgs.nixlore.dev>
References: <331612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331612#issuecomment-2270821102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pattern of `abseil-cpp` pinning and lack of pinning makes no sense to me. 🙂

It is basically: if things break because they do major changes we pin an older version.
