From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: update homepages, vcprompt: move to maintained fork
Date: Sun, 05 Jan 2025 21:41:07 +0000
Message-ID: <371209.c2571759440@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209#issuecomment-2571759440
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In cases where the homepage is being changed to the GitHub repo, should we prefer `inherit (src.meta) homepage;` when it's a match (`cxxtest`, `netperf`, `paulstretch`, `torque`, and `transifex-cli`)?
