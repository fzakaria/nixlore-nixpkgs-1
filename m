From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [23.11] mlflow: 2.7.0 -> 2.12.1
Date: Fri, 03 May 2024 16:04:58 +0000
Message-ID: <289835.c2093305438@nixpkgs.nixlore.dev>
In-Reply-To: <289835@nixpkgs.nixlore.dev>
References: <289835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289835#issuecomment-2093305438
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the version in the stable release seems reasonable, given how much of a pain backporting is in this instance.
However, v2.11.2 and 2.11.3 fixed more path-traversal vulnerabilities, though I couldn't easily find whether they were present in 2.10.2
