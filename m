From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202[301,401]: fix build on aarch64_darwin
Date: Fri, 06 Dec 2024 09:34:49 +0000
Message-ID: <362350.r2484184549@nixpkgs.nixlore.dev>
In-Reply-To: <362350@nixpkgs.nixlore.dev>
References: <362350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362350#pullrequestreview-2484184549
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that the patch needs to be conditional as the cmake code was wrong before  and worked by accident.
