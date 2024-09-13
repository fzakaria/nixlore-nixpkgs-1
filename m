From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: always set http values, even when disabled
Date: Fri, 13 Sep 2024 13:32:39 +0000
Message-ID: <341586.c2348974331@nixpkgs.nixlore.dev>
In-Reply-To: <341586@nixpkgs.nixlore.dev>
References: <341586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341586#issuecomment-2348974331
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the same patch for `nixos-24.05` branch and tested it. It works as expected, the http server is disabled, and I can now do what I wanted to do (have a neo4j webserver on my computer, and then run N nixos-containers with ONLY the bolt db).
