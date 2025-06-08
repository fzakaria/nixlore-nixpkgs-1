From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many GitHub Actions failing due to API rate limit
Date: Sun, 08 Jun 2025 13:40:52 +0000
Message-ID: <413832.c2954086014@nixpkgs.nixlore.dev>
In-Reply-To: <413832@nixpkgs.nixlore.dev>
References: <413832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413832#issuecomment-2954086014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to happen from time to time, but there is no clear pattern emerging, yet. Some parts that failed (getting the merge commits) are run thousands of times successfully in other jobs, so it's unlikely to be something that we can address by changing our workflows.
