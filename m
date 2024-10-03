From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.25.3 -> 2.26.0
Date: Thu, 03 Oct 2024 21:19:39 +0000
Message-ID: <345638.c2392357578@nixpkgs.nixlore.dev>
In-Reply-To: <345638@nixpkgs.nixlore.dev>
References: <345638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345638#issuecomment-2392357578
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We again have that libxml2 problem. Can we define an overlay for one package, or do I need to patch every single dependency that depends on libxml2?
