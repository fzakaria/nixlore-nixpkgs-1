From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 07:01:47 +0000
Message-ID: <422311.r2985793860@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#pullrequestreview-2985793860
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi and welcome (again?) to Nixpkgs. A couple of notes + some general ones: 
- why stdenvNoCC? the scripts use `cc` under the hood, so they need to be wrapped (with makeWrapper) or patched (with patsh)
