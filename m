From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Thu, 18 Jul 2024 13:33:05 +0000
Message-ID: <327592.c2236535901@nixpkgs.nixlore.dev>
In-Reply-To: <327592@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#issuecomment-2236535901
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

basically, instead of building the exe, you build the jar and wrap it. To do that, you find out what task is responsible for building the jar and set gradleBuildTask appropriately.
