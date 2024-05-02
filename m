From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.16.0 -> 0.17.0
Date: Thu, 02 May 2024 09:08:37 +0000
Message-ID: <308433.r2035222257@nixpkgs.nixlore.dev>
In-Reply-To: <308433@nixpkgs.nixlore.dev>
References: <308433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308433#pullrequestreview-2035222257
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you remove `with lib;` in L80 meta? 
Then use `lib.` explicitly when needed.
