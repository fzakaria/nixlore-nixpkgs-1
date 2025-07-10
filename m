From: "lukas-mertens" <lukas-mertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexus: 3.70.1-02 -> 3.96.3-01, adopt
Date: Thu, 10 Jul 2025 10:24:18 +0000
Message-ID: <418246.c3056793928@nixpkgs.nixlore.dev>
In-Reply-To: <418246@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246#issuecomment-3056793928
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@transcaffeine Ah, I see, that's because I already did the migration to h2 before on the previous version. That's why I didn't bump the nexus version to the latest version back then right away to give people time to migrate their db to H2 on the version which supports both. But splitting the package sounds like a good idea...
