From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simulide: add generic builder for other versions
Date: Thu, 18 Jan 2024 05:41:47 +0000
Message-ID: <281649.c1897836259@nixpkgs.nixlore.dev>
In-Reply-To: <281649@nixpkgs.nixlore.dev>
References: <281649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281649#issuecomment-1897836259
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>By the way, sorry about the messed indentation. I yet have not fully configured my editor, so some things ends messed up (I think it was the case of the indentation at the files from the old PR).

Actually, that PR was fine. The issue was that this `generic` builder had to be indented like 2 extra levels compared to the other PR. This made git confused what lines came from where, and now it thinks it got completely rewritten. But it's nothing to worry about.
