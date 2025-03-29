From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.3 -> 8.4
Date: Sat, 29 Mar 2025 17:02:12 +0000
Message-ID: <394112.c2763758655@nixpkgs.nixlore.dev>
In-Reply-To: <394112@nixpkgs.nixlore.dev>
References: <394112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394112#issuecomment-2763758655
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agorakit runs their CI and dev containers on php 8.2. Composer requires 8.2 or greater, but if we want to play it safe we should stick with 8.2.
