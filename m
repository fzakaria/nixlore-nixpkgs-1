From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix and Update bazel-watcher to 0.25.1
Date: Fri, 03 May 2024 13:42:47 +0000
Message-ID: <308775.c2093050935@nixpkgs.nixlore.dev>
In-Reply-To: <308775@nixpkgs.nixlore.dev>
References: <308775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308775#issuecomment-2093050935
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long-term we'll want to fix the build under current versions of Go, but fixing the build first makes sense (esp. as it's release time soon)

PS: I reproduced the build issues, both on `master` and with bazel-watcher v0.25.2
