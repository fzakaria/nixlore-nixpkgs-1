From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numad: 0.5 -> 0.5-unstable-2023-09-06
Date: Thu, 13 Jun 2024 00:55:16 +0000
Message-ID: <315168.c2164156931@nixpkgs.nixlore.dev>
In-Reply-To: <315168@nixpkgs.nixlore.dev>
References: <315168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315168#issuecomment-2164156931
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add `passthru.updateScript = unstableGitUpdater { };`
