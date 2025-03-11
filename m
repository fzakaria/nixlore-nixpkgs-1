From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-json: fix missing tool packages
Date: Tue, 11 Mar 2025 19:53:50 +0000
Message-ID: <388841.r2675953479@nixpkgs.nixlore.dev>
In-Reply-To: <388841@nixpkgs.nixlore.dev>
References: <388841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388841#pullrequestreview-2675953479
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Running a fetchdeps for `rzls` with this change doesn't cause powershell to be removed

Also the passthru update script would have succeeded without manual intervention with this change

Reviewed-by: tris203 <tris203@users.noreply.github.com>
