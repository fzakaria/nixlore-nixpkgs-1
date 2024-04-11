From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: add cjson to obs-studio so RIST support is enabled
Date: Thu, 11 Apr 2024 10:58:53 +0000
Message-ID: <302830.r1993881567@nixpkgs.nixlore.dev>
In-Reply-To: <302830@nixpkgs.nixlore.dev>
References: <302830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302830#pullrequestreview-1993881567
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I agree that there doesn't seem to be a difference in the build outputs because cjson seems to be pulled in by another dependency, it is IMHO good practice to explicitly add the dependency relationship since OBS clearly searches for cjson and depends on it. That way OBS won't break in the future if cjson isn't pulled in anymore transitively.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
