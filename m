From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Tue, 17 Sep 2024 01:35:08 +0000
Message-ID: <336824.c2354333159@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2354333159
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised this breaks `fetch-deps` coverage of all RIDs, and avalonia only works on x86_64-linux for similar reasons.  Marked draft while I fix it.
