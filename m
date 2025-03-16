From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: change alias to throw to avoid confusion
Date: Sun, 16 Mar 2025 18:41:18 +0000
Message-ID: <380102.r2688767024@nixpkgs.nixlore.dev>
In-Reply-To: <380102@nixpkgs.nixlore.dev>
References: <380102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380102#pullrequestreview-2688767024
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Removing the ambiguity makes sense here, I've run into it on other distributions not knowing if it was bird1 or bird2 installed (and praying it was 2). With the various config changes and beast that is multithreading in bird3 it makes sense imo to require explicitly naming if you're using bird2 or 3

Reviewed-by: haylinmoore <haylinmoore@users.noreply.github.com>
